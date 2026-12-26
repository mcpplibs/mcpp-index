#!/usr/bin/env python3
"""gen_multiplatform.py <snapshots> <source> <out.lua> -- the descriptor of compat.ffmpeg.

<snapshots> holds a directory for each configuration (SNAPSHOTS below), as gen_config.sh leaves it: what FFmpeg's
configure generated for a target, and the sources its make compiles. <source> is the unpacked release. The descriptor
holds each thing once, and what no source reads not at all:

  * sources         by directory, `*' with what is left out where that is shorter than the names; those every
                    architecture of a system compiles are in the system's block, the others in `target_cfg' under the
                    architecture they are of
  * list files      once for all systems where they are the same, else in the system's block
  * config.h, config_components.h
                    <name>.base.h with the lines all configurations share, and one <name>.h a system with the rest,
                    the lines of an architecture (and on ARM64 Windows of a compiler) between `#if' and `#endif'
  * config.asm, config_components.asm
                    the same for NASM, which x86_64 alone has
  * a definition of these four is written where a source names it: configure writes one for each component and each
    thing it looked for, and of the 2,294 of config_components.asm the assembly reads one

ARM64 Windows has two configurations. Clang assembles FFmpeg's GNU-syntax NEON sources for the MSVC ABI and has the
one FFmpeg is distributed with there. cl.exe assembles none of them (upstream translates them with a Perl script for
armasm64), and compiles the C alone.

Each configuration is read back out of what is written and held to its snapshot: the definitions that are read, and
the sources the patterns take of <source>.
"""
import re
import sys
from collections import defaultdict
from pathlib import Path

if len(sys.argv) != 4:
    sys.exit(__doc__.splitlines()[0])
SP, SOURCE, OUT = Path(sys.argv[1]), Path(sys.argv[2]), Path(sys.argv[3])
VER, SHA = "8.1.2", "32faba5ef67340d54724941eae1425580791195312a4fd13bf6f820a2818bf22"

# (system, architecture, compiler): the last where a target has a configuration of its own for cl.exe.
SNAPSHOTS = {
    ("linux", "x86_64", ""): "linux-x86_64",
    ("linux", "aarch64", ""): "linux-aarch64",
    ("macosx", "aarch64", ""): "macosx-aarch64",
    ("windows", "x86_64", ""): "windows-x86_64",
    ("windows", "aarch64", ""): "windows-aarch64",
    ("windows", "aarch64", "msvc"): "windows-aarch64-cl",
}
SYSTEMS = ["linux", "macosx", "windows"]
of_system = {s: [v for v in SNAPSHOTS if v[0] == s] for s in SYSTEMS}

# The same in the preprocessor and in a condition of the manifest.
AARCH64 = "defined(__aarch64__) || defined(_M_ARM64)"
X86_64 = "defined(__x86_64__) || defined(_M_X64)"
CL = "defined(_MSC_VER) && !defined(__clang__)"
NONE = '#error "compat.ffmpeg has no configuration for this architecture"'
CFG = {
    ("linux", "x86_64", ""): 'cfg(all(linux, arch = "x86_64"))',
    ("linux", "aarch64", ""): 'cfg(all(linux, arch = "aarch64"))',
    ("windows", "x86_64", ""): 'cfg(all(windows, arch = "x86_64"))',
    ("windows", "aarch64", ""): 'cfg(all(windows, arch = "aarch64", not(compiler = "msvc")))',
}

# generated files that are plain #include'd list fragments / headers
GEN_LISTS = ["libavutil/avconfig.h", "libavutil/ffversion.h",
    "libavcodec/codec_list.c", "libavcodec/parser_list.c", "libavcodec/bsf_list.c",
    "libavformat/demuxer_list.c", "libavformat/muxer_list.c", "libavformat/protocol_list.c",
    "libavfilter/filter_list.c", "libavdevice/indev_list.c", "libavdevice/outdev_list.c"]
# config files, flat lists of independent #define / %define lines
SPLIT_C = ["config.h", "config_components.h"]                 # C headers, every configuration
SPLIT_ASM = ["config.asm", "config_components.asm"]           # NASM, x86_64 only

NEUTRAL_INCLUDE = ["mcpp_generated", "mcpp_generated/libavcodec", "mcpp_generated/libavformat",
    "mcpp_generated/libavfilter", "mcpp_generated/libavdevice", "*/libavcodec"]
# ONLY the ffmpeg source root ('*') goes on include_dirs_after (-idirafter): it
# holds the VERSION file that shadows libc++ <version> on case-insensitive macOS
# (#249). '*/libavcodec' must stay on regular -I — ffmpeg's relative "parser.h"
# style includes need it there (on -idirafter, windows clang-MSVC fails to find
# them, e.g. opus/parser.c → ParseContext undefined).
ROOT_INCLUDE_AFTER = ["*"]
# ...but -idirafter ranks BELOW the system include dirs, and that is a hole on
# any host that has ffmpeg dev headers installed. Debian/Ubuntu put them in
# /usr/include/x86_64-linux-gnu (multiarch, a DEFAULT search dir), so with only
# -idirafter the vendored 8.1.2 tree loses every `#include "libavutil/..."` to
# the host's ffmpeg. That is not a graceful downgrade: the global
# -DHAVE_AV_CONFIG_H below makes the host's PUBLIC headers pull private ones
# the dev package does not ship ('x86/bswap.h', libavutil/internal.h), and the
# 6.x/8.x type skew hits too (incomplete `enum AVAlphaMode`, SwsContext missing
# its typedef). It stayed invisible because the toolchain that built this in CI
# and locally was gcc with --sysroot into a clean xlings subos, where no libav*
# exists; switching to llvm (no sysroot) exposes the host tree.
#
# So the root is placed PER OS — and it has to be one or the other, never both:
# a directory named on -I *and* -idirafter is deduplicated by the compiler down
# to its LAST occurrence, so keeping a redundant -idirafter copy silently
# cancels the -I and the system headers win anyway. Verified on clang 22.1.8:
# identical command line, dropping only the duplicate -idirafter, compiles.
#
#   linux   → plain -I. Case-sensitive filesystem, so ffmpeg's VERSION file can
#             never shadow libc++ <version>; and it is the one platform with a
#             system ffmpeg to lose to.
#   macosx  → -idirafter. Case-insensitive APFS/HFS+ — plain -I is exactly what
#             #249 fixed. Homebrew ffmpeg lives outside the default search path,
#             so there is nothing to outrank anyway.
#   windows → -idirafter. NTFS is case-insensitive too, so -I would bring #249
#             straight back, and MSVC/clang-cl system dirs carry no libav*.
ROOT_ON_PLAIN_I = {"linux"}
X86_INCLUDE = ["*/libavutil/x86", "*/libavcodec/x86", "*/libavfilter/x86",
    "*/libswscale/x86", "*/libswresample/x86"]
NEUTRAL_CFLAGS = ["-DHAVE_AV_CONFIG_H", "-D_ISOC11_SOURCE", "-D_FILE_OFFSET_BITS=64",
    "-D_LARGEFILE_SOURCE", "-w"]
# A word that begins with `--' is a comment of the descriptor.
PER_OS_CFLAGS = {
    "linux":   ["-- musl: <sys/ioctl.h> declares ioctl(int, int, ...) while glibc",
                "-- (and ffmpeg's v4l2 wrappers) use unsigned long — gcc >= 14",
                "-- makes the pointer-type mismatch a hard error by default.",
                "-- Downgrade to a warning so x86_64-linux-musl consumer builds",
                "-- (mcpp build --target x86_64-linux-musl) work; no effect on",
                "-- glibc builds. Verified: full opencv-m + compat.ffmpeg musl",
                "-- static build + tests green with only this change.",
                "-Wno-error=incompatible-pointer-types",
                "-DPIC", "-fomit-frame-pointer", "-fno-math-errno", "-fno-signed-zeros",
                "-pthread", "-D_POSIX_C_SOURCE=200112", "-D_XOPEN_SOURCE=600"],
    "macosx":  ["-DPIC", "-fomit-frame-pointer", "-fno-math-errno", "-fno-signed-zeros",
                "-pthread", "-D_DARWIN_C_SOURCE"],
    "windows": ["-D_USE_MATH_DEFINES", "-DWIN32_LEAN_AND_MEAN", "-D_CRT_SECURE_NO_WARNINGS",
                "-D_CRT_NONSTDC_NO_WARNINGS", "-D_WIN32_WINNT=0x0600"],
}
PER_OS_LDFLAGS = {
    "linux":   ["-lpthread", "-lm"],
    "macosx":  ["-lm"],
}
# By name: each linker has a spelling of its own for them.
WINDOWS_LIBRARIES = ["bcrypt", "ws2_32", "secur32", "user32", "ole32", "oleaut32", "advapi32", "shell32", "gdi32",
    # libavdevice dshow capture backend: strmiids (DirectShow
    # CLSID_/IID_/MEDIATYPE_ GUIDs) + uuid; + shlwapi
    # (SHCreateStreamOnFileA). vfwcap dropped (avicap32.lib absent).
    "strmiids", "uuid", "shlwapi"]
BUILDING = ["avutil", "avcodec", "avformat", "avfilter", "avdevice", "swscale", "swresample"]
PAD = " " * 12


def L(items, ind):
    p = " " * ind
    return "{\n" + "".join(f'{p}    {i}\n' if i.startswith("--") else f'{p}    "{i}",\n' for i in items) + p + "}"


# Windows: the vfwcap (Video-for-Windows) capture indev needs avicap32.lib,
# which the mcpp clang-MSVC toolchain's SDK subset doesn't ship (dshow's
# strmiids IS present). vfwcap is a legacy niche capture backend — drop it:
# source excluded, indev_list entry removed, CONFIG_VFWCAP_INDEV → 0.
WIN_DROP_SOURCES = {"libavdevice/vfwcap.c"}


def read(variant, rel):
    p = SP / SNAPSHOTS[variant] / rel
    if not p.exists():
        return None
    c = p.read_text()
    if variant[0] == "windows":
        if rel == "config_components.h":
            c = c.replace("#define CONFIG_VFWCAP_INDEV 1", "#define CONFIG_VFWCAP_INDEV 0")
        elif rel == "libavdevice/indev_list.c":
            c = "\n".join(l for l in c.splitlines() if "vfwcap" not in l) + "\n"
    return c


def longbracket(name, content, ind):
    assert "]==]" not in content, name
    return f'{" "*ind}["{name}"] = [==[\n{content}]==],'


# ── what the sources read ───────────────────────────────────────────────
# The names a macro puts together, by the file that does: a definition so read is found by no search for its name.
PASTED = {
    "libavcodec/adpcm.c": r"CONFIG_ADPCM_\w+_DECODER",
    "libavcodec/adpcmenc.c": r"CONFIG_ADPCM_\w+_ENCODER",
    "libavcodec/pcm.c": r"CONFIG_PCM_\w+_(EN|DE)CODER",
    "libavformat/img2dec.c": r"CONFIG_IMAGE_\w+_PIPE_DEMUXER",
    "libavformat/pcmdec.c": r"CONFIG_PCM_\w+_DEMUXER",
    "libavformat/pcmenc.c": r"CONFIG_PCM_\w+_MUXER",
    "libavformat/movenc.c": r"CONFIG_(TGP|TG2|MOV|PSP|IPOD|ISMV|F4V|AVIF)_MUXER",
    "libavformat/rtmpproto.c": r"CONFIG_RTMP\w*_PROTOCOL",
    "libavutil/cpu_internal.h": r"HAVE_\w+_(EXTERNAL|INLINE)",     # and HAVE_<extension> itself (`is_read')
    "libavutil/arm/cpu.c": r"HAVE_\w+_(EXTERNAL|INLINE)",
}


def names_read(suffixes):
    """Whether a source of these suffixes, or none of them for all but NASM's, names a definition."""
    words, pasting = set(), set()
    for f in SOURCE.glob("lib*/**/*"):
        if not f.is_file() or (f.suffix in (".asm", ".inc")) != (suffixes == "asm") or f.name.startswith("Makefile"):
            continue
        text = f.read_text(encoding="utf-8", errors="replace")
        words |= set(re.findall(r"\w+", text))
        if re.search(r"\b(CONFIG|HAVE|ARCH)_\w*\s*(##|%\+)", text):
            pasting.add(f.relative_to(SOURCE).as_posix())
    assert suffixes == "asm" and not pasting or pasting == set(PASTED), f"names put together in {sorted(pasting ^ set(PASTED))}"
    pasted = re.compile("|".join(PASTED.values()))
    return lambda name: name in words or (suffixes != "asm" and pasted.fullmatch(name) is not None)


READ = {"h": names_read("c"), "asm": names_read("asm")}


def is_read(name, ext, every):
    """`every': the names configure defines. An extension of a processor, which CPUEXT names, has a definition of its
    own and one for each way its code is written."""
    return READ[ext](name) or (ext == "h" and f"{name}_EXTERNAL" in every)


# ── sources: compressed by directory ────────────────────────────────────
def compress_sources(files, others):
    """The patterns of `files', beside which `others' are compiled too, by patterns of their own."""
    by_dir, beside = defaultdict(set), {(str(Path(f).parent), Path(f).suffix) for f in others}
    for f in files:
        p = Path(f)
        by_dir[(str(p.parent), p.suffix)].add(p.stem)

    def pattern(d, suf, stems):
        return f"*/{d}/{','.join(stems)}{suf}" if len(stems) == 1 else f"*/{d}/{{{','.join(sorted(stems))}}}{suf}"
    out = []
    for (d, suf), stems in sorted(by_dir.items()):
        named = [pattern(d, suf, stems)]
        left = {p.stem for p in (SOURCE / d).glob("*" + suf)} - stems
        # Not `*/': mcpp_generated has directories of these names too, whose files are included and not compiled.
        every = [f"ffmpeg-*/{d}/*{suf}"] + (["!" + pattern(d, suf, left)] if left else [])
        # What is left out here is left out of every pattern of the build.
        out += every if (d, suf) not in beside and sum(map(len, every)) < sum(map(len, named)) else named
    return out


def taken(patterns, generated):
    """The files mcpp compiles by these patterns: of the release, and of what the descriptor writes beside it."""
    files = [f"ffmpeg-{VER}/{f.relative_to(SOURCE).as_posix()}" for f in SOURCE.glob("lib*/**/*.*")]
    files += [f"mcpp_generated/{name}" for name in generated]

    def expand(p):
        m = re.search(r"\{([^{}]*)\}", p)
        return [q for word in m[1].split(",") for q in expand(p[:m.start()] + word + p[m.end():])] if m else [p]

    def matched(sign):
        words = [re.escape(q).replace(r"\*", "[^/]*") for p in patterns if p.startswith("!") == sign for q in expand(p.removeprefix("!"))]
        return set(filter(re.compile("|".join(words) or r"(?!)").fullmatch, files))
    return {f.removeprefix(f"ffmpeg-{VER}/") for f in matched(False) - matched(True)}


# ── the common part and the rest of a flat list of definitions ──────────
def among(per, keep):
    """The lines of the first configuration that all of them have, in its order."""
    shared = set.intersection(*(set(v) for v in per.values()))
    return [l for l in next(iter(per.values())) if l in shared and keep(l)]


def branches(per):
    """The lines a system's configurations do not all share, each between the conditions it is under."""
    x86 = {v: l for v, l in per.items() if v[1] == "x86_64"}
    arm = {v: l for v, l in per.items() if v[1] == "aarch64"}
    if not arm or not x86:
        assert len(per) == 1
        return []
    shared = set(among(per, lambda _: True))
    of_arm = among(arm, lambda l: l not in shared)
    out = [f"#if {AARCH64}", *of_arm]
    own = {v[2]: [l for l in lines if l not in shared and l not in of_arm] for v, lines in arm.items()}
    if len(arm) == 2:
        out += [f"#if {CL}", *own["msvc"], "#else", *own[""], "#endif"]
    return out + [f"#elif {X86_64}", *(l for l in next(iter(x86.values())) if l not in shared), "#else", NONE, "#endif"]


def held(lines, variant):
    """What a configuration reads of lines with the conditions above."""
    truth = {AARCH64: variant[1] == "aarch64", X86_64: variant[1] == "x86_64", CL: variant[2] == "msvc"}
    inside, out = [], []          # for each `#if': whether this branch is read, and whether one was
    for l in lines:
        word, _, condition = l.partition(" ")
        if word == "#if":
            inside.append((truth[condition], truth[condition]))
        elif word in ("#elif", "#else"):
            now = not inside[-1][1] and (word == "#else" or truth[condition])
            inside[-1] = (now, now or inside[-1][1])
        elif word == "#endif":
            inside.pop()
        elif all(now for now, _ in inside):
            out.append(l)
    return out


neutral_gen = {}        # relpath -> content (the same for all systems)
per_os_gen = {s: {} for s in SYSTEMS}


def split(rel, define, included, comment):
    """<rel>.base with what every configuration that has <rel> shares, and <rel> for each system."""
    ext = rel.rsplit(".", 1)[1]
    lines = {v: [l for l in read(v, rel).splitlines() if l.startswith(define)] for v in SNAPSHOTS if read(v, rel) is not None}
    name = {l: re.match(r"\w+", l.removeprefix(define))[0] for of in lines.values() for l in of}
    every = set(name.values())
    lines = {v: [l for l in of if is_read(name[l], ext, every)] for v, of in lines.items()}
    base = among(lines, lambda _: True)
    stem, ext = rel.rsplit(".", 1)
    base_name = f"{stem}.base.{ext}"
    neutral_gen[base_name] = "\n".join(base) + "\n"
    for s in SYSTEMS:
        own = {v: [l for l in lines[v] if l not in base] for v in of_system[s] if v in lines}
        if not own:
            continue
        body = among(own, lambda _: True) + branches(own)
        for v in own:
            assert set(base) | set(held(body, v)) == set(lines[v]), f"{rel} of {v}"
        per_os_gen[s][rel] = included(rel, base_name, [comment.format(base_name), *body])


def c_header(rel, base_name, lines):
    guard = "FFMPEG_" + re.sub(r'[^A-Z0-9]', '_', rel.upper())
    return "\n".join([lines[0], f"#ifndef {guard}", f"#define {guard}", f'#include "{base_name}"', *lines[1:],
                      f"#endif /* {guard} */"]) + "\n"


# 1) list files: once where they are the same everywhere, else by system
for rel in GEN_LISTS:
    have = {v: read(v, rel) for v in SNAPSHOTS}
    cl = have.pop(("windows", "aarch64", "msvc"))
    if rel == "libavutil/avconfig.h":      # a public header, and cl.exe on ARM64 has a line of its own in it
        text = next(iter(have.values()))
        other = [l for l in cl.splitlines() if l not in text.splitlines()]
        line = [l for l in text.splitlines() if l not in cl.splitlines()]
        assert len(set(have.values())) == len(other) == len(line) == 1
        neutral_gen[rel] = text.replace(line[0], f"#if defined(_M_ARM64) && !defined(__clang__)\n{other[0]}\n#else\n{line[0]}\n#endif")
        continue
    if len(set(have.values()) | {cl}) == 1:
        neutral_gen[rel] = cl
        continue
    have[("windows", "aarch64", "msvc")] = cl
    for s in SYSTEMS:
        of = {have[v] for v in of_system[s]}
        assert len(of) == 1, f"{rel} differs between the architectures of {s}"
        per_os_gen[s][rel] = of.pop()

# 2) the configuration, for C and for NASM
for rel in SPLIT_C:
    split(rel, "#define ", c_header, "/* mcpp: what this system has beside {} */")
for rel in SPLIT_ASM:
    split(rel, "%define ", lambda rel, base_name, lines: "\n".join([lines[0], f'%include "{base_name}"', *lines[1:]]) + "\n",
          "; mcpp: what this system has beside {}")


# ── emit ────────────────────────────────────────────────────────────────
def gen_block(d, ind):
    # generated_files keys MUST carry the mcpp_generated/ prefix so they
    # materialize under <builddir>/mcpp_generated/ (on the -I include path).
    return "{\n" + "\n".join(longbracket("mcpp_generated/" + k, d[k], ind + 4)
                             for k in sorted(d)) + f"\n{' '*ind}}},"


def read_sources(variant):
    out = [l.strip().removeprefix("src/") for l in (SP / SNAPSHOTS[variant] / "sources.txt").read_text().splitlines()]
    return [l for l in out if l and not l.startswith("-") and not (variant[0] == "windows" and l in WIN_DROP_SOURCES)]


# Reference (dir set per basename) from the systems that build clean (linux+macosx).
# FFmpeg's shared sources (file_open.c, log2_tab.c, …) are compiled into EACH lib
# by upstream's build; the windows make-n snapshot captured them per-lib, but on
# mcpp's single-lib build those per-lib copies collide (LNK2005 ff_open already
# defined). linux/macosx snapshots list each shared source once (at its real
# dir), so restrict any system's shared-source basenames to the dirs the clean ones
# use. Genuinely-distinct same-basename files (libavcodec/4xm.c vs
# libavformat/4xm.c) appear in multiple dirs in the reference too, so both stay.
_ref = defaultdict(set)
for _v in SNAPSHOTS:
    for _l in read_sources(_v) if _v[0] != "windows" else ():
        _ref[Path(_l).name].add(str(Path(_l).parent))


def sources_of(variant):
    return {l for l in read_sources(variant) if Path(l).name not in _ref or str(Path(l).parent) in _ref[Path(l).name]}


sources = {v: sources_of(v) for v in SNAPSHOTS}
common = {s: set.intersection(*(sources[v] for v in of_system[s])) for s in SYSTEMS}
assert sources[("windows", "aarch64", "msvc")] == common["windows"], "cl.exe compiles a source no other configuration has"
counts = {SNAPSHOTS[v]: len(sources[v]) for v in SNAPSHOTS}
of_block = {s: compress_sources(common[s], set.union(*(sources[v] for v in of_system[s])) - common[s]) for s in SYSTEMS}
of_arch = {v: compress_sources(sources[v] - common[v[0]], common[v[0]]) for v in CFG}
for v in SNAPSHOTS:
    assert taken(of_block[v[0]] + of_arch.get(v, []), [*neutral_gen, *per_os_gen[v[0]]]) == sources[v], f"the sources of {v}"


def per_os_block(s):
    parts = [f'{PAD}cflags = {L(PER_OS_CFLAGS[s], 12)},']
    if s == "windows":
        parts.append(f'{PAD}runtime = {{\n{PAD}    libraries = {L(WINDOWS_LIBRARIES, 16)},\n{PAD}}},')
    else:
        parts.append(f'{PAD}ldflags = {L(PER_OS_LDFLAGS[s], 12)},')
    root = "include_dirs" if s in ROOT_ON_PLAIN_I else "include_dirs_after"
    parts.append(f'{PAD}{root} = {L(ROOT_INCLUDE_AFTER, 12)},')
    parts.append(f'{PAD}sources = {L(of_block[s], 12)},')
    parts.append(f'{PAD}generated_files = ' + gen_block(per_os_gen[s], 12))
    return f'        {s} = {{\n' + "\n".join(parts) + '\n        },'


def arch_block(variant):
    x86 = variant[1] == "x86_64"
    parts = []
    if variant[0] == "windows" and not x86:
        # configure compiles for ARM64 Windows as position-independent, which the NEON sources read.
        parts.append(f'{PAD}    cflags = {L(["-DPIC"], 16)},')
    if x86:
        parts.append(f'{PAD}    include_dirs = {L(X86_INCLUDE, 16)},')
        parts.append(f'{PAD}    flags = {{\n{PAD}        {{ glob = "**/*.asm", asmflags = {{ "-Pconfig.asm" }} }},\n{PAD}    }},')
    parts.append(f'{PAD}    sources = {L(of_arch[variant], 16)},')
    return f"{PAD}['{CFG[variant]}'] = {{\n" + "\n".join(parts) + f'\n{PAD}}},'


blocks = [per_os_block(s) for s in SYSTEMS]
# FFmpeg's own configure compiles with C11 atomics where cl.exe has them.
arch_blocks = [arch_block(v) for v in CFG] + [
    f"""{PAD}['cfg(compiler = "msvc")'] = {{ cflags = {{ "/experimental:c11atomics" }} }},"""]
bflags = [f'            {{ glob = "*/lib{lib}/**", defines = {{ "BUILDING_{lib}" }} }},' for lib in BUILDING]
url_g = f"https://ffmpeg.org/releases/ffmpeg-{VER}.tar.gz"
url_cn = f"https://gitcode.com/mcpp-res/ffmpeg/releases/download/{VER}/ffmpeg-{VER}.tar.gz"

lua = f'''-- FFmpeg {VER} for Linux and Windows (x86_64, aarch64) and macOS (arm64),
-- full source build. The configuration of each system is a frozen snapshot;
-- consumers build from source with zero configure/make. Written by
-- tools/compat-ffmpeg/gen_multiplatform.py — do not edit.
-- Each thing stands here once: a directory's sources as `*' and what is left
-- out of it, list files shared when identical, config.{{h,asm}} and
-- config_components.{{h,asm}} split into a neutral <name>.base and what a system
-- and an architecture have beside it, without the definitions no source reads.
-- The sources of an architecture are in `target_cfg'. On ARM64 Windows,
-- Clang assembles the NEON sources for the MSVC ABI; cl.exe, which reads no
-- GNU assembly, compiles the C alone.
-- ffmpeg source root sits on
-- include_dirs_after (-idirafter, mcpp#249) on macOS/windows so libc++
-- <version> is not shadowed by ffmpeg's VERSION file on their case-insensitive
-- filesystems. On linux it is on plain include_dirs INSTEAD: -idirafter ranks
-- below the system dirs, so a host-installed ffmpeg (/usr/include/x86_64-linux-
-- gnu on Debian/Ubuntu) would otherwise outrank the vendored 8.1.2 tree. Never
-- both -- a dir named on -I and -idirafter dedupes to the last one, cancelling
-- the -I.
package = {{
    spec = "1",
    namespace = "compat",
    name = "ffmpeg",
    description = "FFmpeg {VER} multimedia libraries, full source build (LGPL profile, multi-platform)",
    licenses = {{"LGPL-2.1-or-later"}},
    repo = "https://ffmpeg.org",
    type = "package",
    xpm = {{
        linux = {{
            ["{VER}"] = {{
                mcpp_prebuilt = "xim:ffmpeg-dev@{VER}",
                url = {{
                    GLOBAL = "{url_g}",
                    CN = "{url_cn}",
                }},
                sha256 = "{SHA}",
            }},
        }},
        macosx = {{ ref = "linux" }},
        windows = {{ ref = "linux" }},
    }},
    mcpp = {{
        c_standard = "c17",
        targets = {{ ffmpeg = {{ kind = "lib" }} }},
        include_dirs = {L(NEUTRAL_INCLUDE, 8)},
        cflags = {L(NEUTRAL_CFLAGS, 8)},
        flags = {{
{chr(10).join(bflags)}
        }},
        generated_files = {gen_block(neutral_gen, 8)}
        target_cfg = {{
{chr(10).join(arch_blocks)}
        }},
{chr(10).join(blocks)}
    }},
}}
'''
OUT.write_text(lua)
print(f"wrote {OUT.name}: {counts} sources, neutral_gen={len(neutral_gen)} files, "
      f"{len(lua.splitlines())} lines ({len(lua)//1024} KiB)")
