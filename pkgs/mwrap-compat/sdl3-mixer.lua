-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.sdl3-mixer: SDL_mixer 3, audio loading and mixing for SDL, built from the upstream release over compat.sdl3
-- and the audio libraries of the index, so a program holds one SDL and one copy of each codec.
--
-- The decoders are fixed; none is loaded at run time:
--   FLAC and MP3 (the dr_flac and dr_mp3 of compat.dr_libs), Ogg Vorbis (compat.vorbis), Opus (compat.opusfile), WAV,
--   AIFF, VOC, AU, raw PCM and generated sine waves (built in), MIDI (the bundled TiMidity, under the Artistic License
--   or the LGPL; it needs instrument patches and a timidity.cfg at run time, TIMIDITY_CFG names one).
-- Off: FluidSynth, mpg123, libxmp, game-music-emu and WavPack, stb_vorbis (libvorbis decodes Ogg Vorbis here), and
-- the libFLAC decoder: in SDL_mixer 3.2.6 it loses the first FLAC block of every playback (its seek to the start, which
-- each playback begins with, writes that block before there is a stream to write to), dr_flac's does not.
--
-- SDL_mixer's decoder_drflac.c and decoder_drmp3.c compile their own copies of dr_flac and dr_mp3. Each is compiled
-- here through a unit that includes compat.dr_libs' header first and marks the implementation as done, so the program
-- holds one of each.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "sdl3-mixer",
    description = "SDL_mixer 3: audio decoding and mixing for SDL",
    licenses    = {"Zlib", "Artistic-1.0-Perl"},
    repo        = "https://github.com/libsdl-org/SDL_mixer",
    type        = "package",

    xpm = {
        linux = {
            ["3.2.6"] = {
                url    = "https://github.com/libsdl-org/SDL_mixer/releases/download/release-3.2.6/SDL3_mixer-3.2.6.tar.gz",
                sha256 = "21ae2d101350e0aae075383c01a51aa5a66f18bf87181fd83df1707926b50569",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language             = "c++23",
        import_std           = false,
        -- */src is for the generated units below alone: consumers do not search it (private_include_dirs).
        include_dirs         = {"*/include", "*/src"},
        private_include_dirs = {"*/src"},
        generated_files      = {
            ["mcpp_generated/sdl3_mixer_drflac.c"] = [==[
/* compat.sdl3-mixer: SDL_mixer's FLAC decoder over compat.dr_libs (see the descriptor). */
#include <dr_flac.h>
#undef DRFLAC_API
#define dr_flac_c /* the implementation is compat.dr_libs' */
#include <decoder_drflac.c>
]==],
            ["mcpp_generated/sdl3_mixer_drmp3.c"] = [==[
/* compat.sdl3-mixer: SDL_mixer's MP3 decoder over compat.dr_libs (see the descriptor). */
#include <dr_mp3.h>
#undef DRMP3_API
#define dr_mp3_c /* the implementation is compat.dr_libs' */
#include <decoder_drmp3.c>
]==],
        },
        sources = {
            "mcpp_generated/sdl3_mixer_drflac.c",
            "mcpp_generated/sdl3_mixer_drmp3.c",
            "*/src/SDL_mixer.c",
            "*/src/SDL_mixer_metadata_tags.c",
            "*/src/SDL_mixer_spatialization.c",
            "*/src/decoder_aiff.c",
            "*/src/decoder_au.c",
            "*/src/decoder_opus.c",
            "*/src/decoder_raw.c",
            "*/src/decoder_sinewave.c",
            "*/src/decoder_timidity.c",
            "*/src/decoder_voc.c",
            "*/src/decoder_vorbis.c",
            "*/src/decoder_wav.c",
            "*/src/timidity/common.c",
            "*/src/timidity/instrum.c",
            "*/src/timidity/mix.c",
            "*/src/timidity/output.c",
            "*/src/timidity/playmidi.c",
            "*/src/timidity/readmidi.c",
            "*/src/timidity/resample.c",
            "*/src/timidity/tables.c",
            "*/src/timidity/timidity.c",
        },
        cflags = {
            "-DDECODER_AIFF", "-DDECODER_AU", "-DDECODER_FLAC_DRFLAC", "-DDECODER_MIDI_TIMIDITY",
            "-DDECODER_MP3_DRMP3", "-DDECODER_OGGVORBIS_VORBISFILE", "-DDECODER_OPUS", "-DDECODER_VOC", "-DDECODER_WAV",
        },
        targets = { ["sdl3-mixer"] = { kind = "lib" } },
        deps    = {
            -- The release the collection's sdl3 package (mcpplibs.mwrap.sdl3) is built on, or a later 3.4.
            ["compat.sdl3"]     = "^3.4.18",
            ["compat.vorbis"]   = "^1.3.7",
            ["compat.ogg"]      = "^1.3.6",
            ["compat.opusfile"] = "0.12",
            ["compat.opus"]     = "^1.6.1",
            ["compat.dr_libs"]  = "2026.03.03",
        },
    },
}
