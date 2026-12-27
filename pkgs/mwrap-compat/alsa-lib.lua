-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.alsa-lib -- alsa-lib 1.2.16.1, the user-space interface of the Linux sound system (LGPL-2.1-or-later):
-- libasound with libatopology's sources in one library. Linux only, as upstream.
--
-- A shared library with the system's soname, libasound.so.2, as upstream builds it by default: the plugins of the
-- system (PulseAudio's, PipeWire's) are loaded at run time and ask for libasound.so.2, and the loader gives them the
-- one the program already holds, so one ALSA is in the process. Without versioned symbols (no version script).
--
-- Sources are those `configure --disable-shared --enable-static && make` compiled on Linux x86_64, built here with
-- -DPIC as for the shared library; config.h, asoundlib.h and version.h are what configure wrote. Configuration is read
-- from the system at run time: /usr/share/alsa (ALSA_CONFIG_DIR), then /etc/asound.conf and ~/.asoundrc; plugins
-- from the distribution's alsa-lib plugin directory (ALSA_PLUGIN_DIR).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "alsa-lib",
    description = "ALSA library: sound cards, mixers, MIDI and the sequencer (shared, libasound.so.2)",
    licenses    = { "LGPL-2.1-or-later" },
    repo        = "https://github.com/alsa-project/alsa-lib",
    type        = "package",

    xpm = {
        linux = {
            ["1.2.16.1"] = {
                url    = {
                    GLOBAL = "https://www.alsa-project.org/files/pub/lib/alsa-lib-1.2.16.1.tar.bz2",
                    CN     = "https://gitcode.com/mcpp-res/alsa-lib/releases/download/1.2.16.1/alsa-lib-1.2.16.1.tar.bz2",
                },
                sha256 = "f740db7f488255944ffd4428416ee3390a96742856916433df468c281436480e",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
    },

    mcpp = {
        language        = "c++23",
        import_std      = false,
        c_standard      = "gnu11",
        license_files   = { "*/COPYING" },
        generated_files = {
            ["mcpp_generated/private/config.h"] = [==[


#define ALOAD_DEVICE_DIRECTORY "/dev/"

#define ALSA_CONFIG_DIR "/usr/share/alsa"

#define ALSA_DEVICE_DIRECTORY "/dev/snd/"

#define ALSA_PKGCONF_DIR "/usr/lib/pkgconfig"

const char *mcpp_alsa_plugin_dir(void);
#define ALSA_PLUGIN_DIR mcpp_alsa_plugin_dir()

#define BUILD_HWDEP "1"

#define BUILD_MIXER "1"

#define BUILD_PCM "1"

#define BUILD_PCM_PLUGIN_ADPCM "1"

#define BUILD_PCM_PLUGIN_ALAW "1"

#define BUILD_PCM_PLUGIN_IEC958 "1"

#define BUILD_PCM_PLUGIN_LFLOAT "1"

#define BUILD_PCM_PLUGIN_MMAP_EMUL "1"

#define BUILD_PCM_PLUGIN_MULAW "1"

#define BUILD_PCM_PLUGIN_RATE "1"

#define BUILD_PCM_PLUGIN_ROUTE "1"

#define BUILD_RAWMIDI "1"

#define BUILD_SEQ "1"

#define BUILD_TOPOLOGY "1"

#define BUILD_UCM "1"

#define HAVE_ATTRIBUTE_SYMVER 0

#define HAVE_CLOCK_GETTIME 1

#define HAVE_DECL_CLOSEFROM 1

#define HAVE_DLFCN_H 1

#define HAVE_EACCESS 1

#define HAVE_ENDIAN_H 1

#define HAVE_INTTYPES_H 1

#define HAVE_LFS 1

#define HAVE_LIBDL 1

#define HAVE_LIBPTHREAD 1

#define HAVE_LIBRT 1

#define HAVE_MALLOC_H 1

#if defined(__x86_64__) || defined(__i386__)
#define HAVE_MMX "1"
#endif

#define HAVE_PTHREAD_MUTEX_RECURSIVE

#define HAVE_STDINT_H 1

#define HAVE_STDIO_H 1

#define HAVE_STDLIB_H 1

#define HAVE_STRINGS_H 1

#define HAVE_STRING_H 1

#define HAVE_SYS_SHM_H 1

#define HAVE_SYS_STAT_H 1

#define HAVE_SYS_TIME_H 1

#define HAVE_SYS_TYPES_H 1

#define HAVE_UNISTD_H 1

#define HAVE_USELOCALE 1

#define HAVE_WCHAR_H 1

#define HAVE___THREAD 1

#define LT_OBJDIR ".libs/"

#define PACKAGE "alsa-lib"

#define PACKAGE_BUGREPORT ""

#define PACKAGE_NAME "alsa-lib"

#define PACKAGE_STRING "alsa-lib 1.2.16.1"

#define PACKAGE_TARNAME "alsa-lib"

#define PACKAGE_URL ""

#define PACKAGE_VERSION "1.2.16.1"

#define SND_MAX_CARDS 32

#define STDC_HEADERS 1

#define SUPPORT_ALOAD "1"

#define THREAD_SAFE_API "1"

#define TMPDIR "/tmp"

#ifndef _ALL_SOURCE
# define _ALL_SOURCE 1
#endif

#ifndef _DARWIN_C_SOURCE
# define _DARWIN_C_SOURCE 1
#endif

#ifndef __EXTENSIONS__
# define __EXTENSIONS__ 1
#endif

#ifndef _GNU_SOURCE
# define _GNU_SOURCE 1
#endif

#ifndef _HPUX_ALT_XOPEN_SOCKET_API
# define _HPUX_ALT_XOPEN_SOCKET_API 1
#endif

#ifndef _MINIX

#endif

#ifndef _NETBSD_SOURCE
# define _NETBSD_SOURCE 1
#endif

#ifndef _OPENBSD_SOURCE
# define _OPENBSD_SOURCE 1
#endif

#ifndef _POSIX_SOURCE

#endif

#ifndef _POSIX_1_SOURCE

#endif

#ifndef _POSIX_PTHREAD_SEMANTICS
# define _POSIX_PTHREAD_SEMANTICS 1
#endif

#ifndef __STDC_WANT_IEC_60559_ATTRIBS_EXT__
# define __STDC_WANT_IEC_60559_ATTRIBS_EXT__ 1
#endif

#ifndef __STDC_WANT_IEC_60559_BFP_EXT__
# define __STDC_WANT_IEC_60559_BFP_EXT__ 1
#endif

#ifndef __STDC_WANT_IEC_60559_DFP_EXT__
# define __STDC_WANT_IEC_60559_DFP_EXT__ 1
#endif

#ifndef __STDC_WANT_IEC_60559_EXT__
# define __STDC_WANT_IEC_60559_EXT__ 1
#endif

#ifndef __STDC_WANT_IEC_60559_FUNCS_EXT__
# define __STDC_WANT_IEC_60559_FUNCS_EXT__ 1
#endif

#ifndef __STDC_WANT_IEC_60559_TYPES_EXT__
# define __STDC_WANT_IEC_60559_TYPES_EXT__ 1
#endif

#ifndef __STDC_WANT_LIB_EXT2__
# define __STDC_WANT_LIB_EXT2__ 1
#endif

#ifndef __STDC_WANT_MATH_SPEC_FUNCS__
# define __STDC_WANT_MATH_SPEC_FUNCS__ 1
#endif

#ifndef _TANDEM_SOURCE
# define _TANDEM_SOURCE 1
#endif

#ifndef _XOPEN_SOURCE

#endif

#define VERSION "1.2.16.1"

#define __SYMBOL_PREFIX ""

#ifndef __cplusplus

#endif
]==],
            ["mcpp_generated/private/version.h"] = [==[
#include "../public/alsa/version.h"
]==],
            ["mcpp_generated/private/asoundlib.h"] = [==[
#include "../public/alsa/asoundlib.h"
]==],
            ["mcpp_generated/src/plugin_dir.c"] = [==[
/* compat.alsa-lib: the directory of the system's ALSA plugins (ALSA_PLUGIN_DIR in the environment comes first,
   src/dlmisc.c). */
#include <unistd.h>

const char *mcpp_alsa_plugin_dir(void)
{
    static const char *const places[] = {
#if defined(__x86_64__)
        "/usr/lib/x86_64-linux-gnu/alsa-lib",
#elif defined(__aarch64__)
        "/usr/lib/aarch64-linux-gnu/alsa-lib",
#endif
        "/usr/lib64/alsa-lib",
    };
    unsigned i;
    for (i = 0; i < sizeof places / sizeof places[0]; i++)
        if (access(places[i], F_OK) == 0)
            return places[i];
    return "/usr/lib/alsa-lib";
}
]==],
            ["mcpp_generated/public/alsa/asoundlib.h"] = [==[
/**
 * \file include/asoundlib.h
 * \brief Application interface library for the ALSA driver
 * \author Jaroslav Kysela <perex@perex.cz>
 * \author Abramo Bagnara <abramo@alsa-project.org>
 * \author Takashi Iwai <tiwai@suse.de>
 * \date 1998-2001
 *
 * Application interface library for the ALSA driver
 */
/*
 *   This library is free software; you can redistribute it and/or modify
 *   it under the terms of the GNU Lesser General Public License as
 *   published by the Free Software Foundation; either version 2.1 of
 *   the License, or (at your option) any later version.
 *
 *   This program is distributed in the hope that it will be useful,
 *   but WITHOUT ANY WARRANTY; without even the implied warranty of
 *   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 *   GNU Lesser General Public License for more details.
 *
 *   You should have received a copy of the GNU Lesser General Public
 *   License along with this library; if not, write to the Free Software
 *   Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston, MA  02110-1301  USA
 *
 */

#ifndef __ASOUNDLIB_H
#define __ASOUNDLIB_H

#include <unistd.h>
#include <stdio.h>
#include <stdlib.h>
#include <sys/types.h>
#include <string.h>
#include <fcntl.h>
#include <assert.h>
#include <poll.h>
#include <errno.h>
#include <stdarg.h>
#include <stdint.h>
#include <time.h>
#include <endian.h>

#ifndef DOC_HIDDEN
#ifndef __GNUC__
#define __inline__ inline
#endif
#endif /* DOC_HIDDEN */

#include <alsa/asoundef.h>
#include <alsa/version.h>
#include <alsa/global.h>
#include <alsa/input.h>
#include <alsa/output.h>
#include <alsa/error.h>
#include <alsa/conf.h>
#include <alsa/pcm.h>
#include <alsa/rawmidi.h>
#include <alsa/ump.h>
#include <alsa/timer.h>
#include <alsa/hwdep.h>
#include <alsa/control.h>
#include <alsa/mixer.h>
#include <alsa/ump_msg.h>
#include <alsa/seq_event.h>
#include <alsa/seq.h>
#include <alsa/seqmid.h>
#include <alsa/seq_midi_event.h>

#endif /* __ASOUNDLIB_H */
]==],
            ["mcpp_generated/public/alsa/version.h"] = [==[
/*
 *  version.h
 */

#define SND_LIB_MAJOR		1 /**< major number of library version */
#define SND_LIB_MINOR		2 /**< minor number of library version */
#define SND_LIB_SUBMINOR	16 /**< subminor number of library version */
#define SND_LIB_EXTRAVER	1000000 /**< extra version number, used mainly for betas */
/** library version */
#define SND_LIB_VER(maj, min, sub) (((maj)<<16)|((min)<<8)|(sub))
#define SND_LIB_VERSION SND_LIB_VER(SND_LIB_MAJOR, SND_LIB_MINOR, SND_LIB_SUBMINOR)
/** library version (string) */
#define SND_LIB_VERSION_STR	"1.2.16.1"
]==],
            ["mcpp_generated/public/alsa/asoundef.h"] = [==[
#include "../../../alsa-lib-1.2.16.1/include/asoundef.h"
]==],
            ["mcpp_generated/public/alsa/global.h"] = [==[
#include "../../../alsa-lib-1.2.16.1/include/global.h"
]==],
            ["mcpp_generated/public/alsa/input.h"] = [==[
#include "../../../alsa-lib-1.2.16.1/include/input.h"
]==],
            ["mcpp_generated/public/alsa/output.h"] = [==[
#include "../../../alsa-lib-1.2.16.1/include/output.h"
]==],
            ["mcpp_generated/public/alsa/error.h"] = [==[
#include "../../../alsa-lib-1.2.16.1/include/error.h"
]==],
            ["mcpp_generated/public/alsa/conf.h"] = [==[
#include "../../../alsa-lib-1.2.16.1/include/conf.h"
]==],
            ["mcpp_generated/public/alsa/control.h"] = [==[
#include "../../../alsa-lib-1.2.16.1/include/control.h"
]==],
            ["mcpp_generated/public/alsa/control_plugin.h"] = [==[
#include "../../../alsa-lib-1.2.16.1/include/control_plugin.h"
]==],
            ["mcpp_generated/public/alsa/control_external.h"] = [==[
#include "../../../alsa-lib-1.2.16.1/include/control_external.h"
]==],
            ["mcpp_generated/public/alsa/pcm.h"] = [==[
#include "../../../alsa-lib-1.2.16.1/include/pcm.h"
]==],
            ["mcpp_generated/public/alsa/pcm_old.h"] = [==[
#include "../../../alsa-lib-1.2.16.1/include/pcm_old.h"
]==],
            ["mcpp_generated/public/alsa/timer.h"] = [==[
#include "../../../alsa-lib-1.2.16.1/include/timer.h"
]==],
            ["mcpp_generated/public/alsa/pcm_plugin.h"] = [==[
#include "../../../alsa-lib-1.2.16.1/include/pcm_plugin.h"
]==],
            ["mcpp_generated/public/alsa/pcm_rate.h"] = [==[
#include "../../../alsa-lib-1.2.16.1/include/pcm_rate.h"
]==],
            ["mcpp_generated/public/alsa/pcm_external.h"] = [==[
#include "../../../alsa-lib-1.2.16.1/include/pcm_external.h"
]==],
            ["mcpp_generated/public/alsa/pcm_extplug.h"] = [==[
#include "../../../alsa-lib-1.2.16.1/include/pcm_extplug.h"
]==],
            ["mcpp_generated/public/alsa/pcm_ioplug.h"] = [==[
#include "../../../alsa-lib-1.2.16.1/include/pcm_ioplug.h"
]==],
            ["mcpp_generated/public/alsa/rawmidi.h"] = [==[
#include "../../../alsa-lib-1.2.16.1/include/rawmidi.h"
]==],
            ["mcpp_generated/public/alsa/ump.h"] = [==[
#include "../../../alsa-lib-1.2.16.1/include/ump.h"
]==],
            ["mcpp_generated/public/alsa/ump_msg.h"] = [==[
#include "../../../alsa-lib-1.2.16.1/include/ump_msg.h"
]==],
            ["mcpp_generated/public/alsa/hwdep.h"] = [==[
#include "../../../alsa-lib-1.2.16.1/include/hwdep.h"
]==],
            ["mcpp_generated/public/alsa/mixer.h"] = [==[
#include "../../../alsa-lib-1.2.16.1/include/mixer.h"
]==],
            ["mcpp_generated/public/alsa/mixer_abst.h"] = [==[
#include "../../../alsa-lib-1.2.16.1/include/mixer_abst.h"
]==],
            ["mcpp_generated/public/alsa/seq_event.h"] = [==[
#include "../../../alsa-lib-1.2.16.1/include/seq_event.h"
]==],
            ["mcpp_generated/public/alsa/seq.h"] = [==[
#include "../../../alsa-lib-1.2.16.1/include/seq.h"
]==],
            ["mcpp_generated/public/alsa/seqmid.h"] = [==[
#include "../../../alsa-lib-1.2.16.1/include/seqmid.h"
]==],
            ["mcpp_generated/public/alsa/seq_midi_event.h"] = [==[
#include "../../../alsa-lib-1.2.16.1/include/seq_midi_event.h"
]==],
            ["mcpp_generated/public/alsa/use-case.h"] = [==[
#include "../../../alsa-lib-1.2.16.1/include/use-case.h"
]==],
            ["mcpp_generated/public/alsa/topology.h"] = [==[
#include "../../../alsa-lib-1.2.16.1/include/topology.h"
]==],
            ["mcpp_generated/public/alsa/sound/asound_fm.h"] = [==[
#include "../../../../alsa-lib-1.2.16.1/include/sound/asound_fm.h"
]==],
            ["mcpp_generated/public/alsa/sound/uapi/asound_fm.h"] = [==[
#include "../../../../../alsa-lib-1.2.16.1/include/sound/uapi/asound_fm.h"
]==],
            ["mcpp_generated/public/alsa/sound/hdsp.h"] = [==[
#include "../../../../alsa-lib-1.2.16.1/include/sound/hdsp.h"
]==],
            ["mcpp_generated/public/alsa/sound/uapi/hdsp.h"] = [==[
#include "../../../../../alsa-lib-1.2.16.1/include/sound/uapi/hdsp.h"
]==],
            ["mcpp_generated/public/alsa/sound/hdspm.h"] = [==[
#include "../../../../alsa-lib-1.2.16.1/include/sound/hdspm.h"
]==],
            ["mcpp_generated/public/alsa/sound/uapi/hdspm.h"] = [==[
#include "../../../../../alsa-lib-1.2.16.1/include/sound/uapi/hdspm.h"
]==],
            ["mcpp_generated/public/alsa/sound/sb16_csp.h"] = [==[
#include "../../../../alsa-lib-1.2.16.1/include/sound/sb16_csp.h"
]==],
            ["mcpp_generated/public/alsa/sound/uapi/sb16_csp.h"] = [==[
#include "../../../../../alsa-lib-1.2.16.1/include/sound/uapi/sb16_csp.h"
]==],
            ["mcpp_generated/public/alsa/sound/sscape_ioctl.h"] = [==[
#include "../../../../alsa-lib-1.2.16.1/include/sound/sscape_ioctl.h"
]==],
            ["mcpp_generated/public/alsa/sound/uapi/sscape_ioctl.h"] = [==[
#include "../../../../../alsa-lib-1.2.16.1/include/sound/uapi/sscape_ioctl.h"
]==],
            ["mcpp_generated/public/alsa/sound/emu10k1.h"] = [==[
#include "../../../../alsa-lib-1.2.16.1/include/sound/emu10k1.h"
]==],
            ["mcpp_generated/public/alsa/sound/uapi/emu10k1.h"] = [==[
#include "../../../../../alsa-lib-1.2.16.1/include/sound/uapi/emu10k1.h"
]==],
            ["mcpp_generated/public/alsa/sound/asoc.h"] = [==[
#include "../../../../alsa-lib-1.2.16.1/include/sound/asoc.h"
]==],
            ["mcpp_generated/public/alsa/sound/uapi/asoc.h"] = [==[
#include "../../../../../alsa-lib-1.2.16.1/include/sound/uapi/asoc.h"
]==],
            ["mcpp_generated/public/alsa/sound/tlv.h"] = [==[
#include "../../../../alsa-lib-1.2.16.1/include/sound/tlv.h"
]==],
            ["mcpp_generated/public/alsa/sound/uapi/tlv.h"] = [==[
#include "../../../../../alsa-lib-1.2.16.1/include/sound/uapi/tlv.h"
]==],
        },
        include_dirs         = { "mcpp_generated/public", "mcpp_generated/private", "*/include" },
        private_include_dirs = { "mcpp_generated/private", "*/include" },
        cflags          = { "-DPIC", "-DHAVE_CONFIG_H", "-D_GNU_SOURCE", "-pthread" },
        ldflags         = { "-pthread", "-ldl", "-lm", "-lrt" },
        sources         = {
            "*/src/async.c",
            "*/src/conf.c",
            "*/src/confeval.c",
            "*/src/confmisc.c",
            "*/src/control/cards.c",
            "*/src/control/control.c",
            "*/src/control/control_empty.c",
            "*/src/control/control_ext.c",
            "*/src/control/control_hw.c",
            "*/src/control/control_plugin.c",
            "*/src/control/control_remap.c",
            "*/src/control/control_shm.c",
            "*/src/control/control_symbols.c",
            "*/src/control/ctlparse.c",
            "*/src/control/eld.c",
            "*/src/control/hcontrol.c",
            "*/src/control/namehint.c",
            "*/src/control/setup.c",
            "*/src/control/tlv.c",
            "*/src/dlmisc.c",
            "*/src/error.c",
            "*/src/hwdep/hwdep.c",
            "*/src/hwdep/hwdep_hw.c",
            "*/src/hwdep/hwdep_symbols.c",
            "*/src/input.c",
            "*/src/mixer/bag.c",
            "*/src/mixer/mixer.c",
            "*/src/mixer/simple.c",
            "*/src/mixer/simple_abst.c",
            "*/src/mixer/simple_none.c",
            "*/src/names.c",
            "*/src/output.c",
            "*/src/pcm/interval.c",
            "*/src/pcm/mask.c",
            "*/src/pcm/pcm.c",
            "*/src/pcm/pcm_adpcm.c",
            "*/src/pcm/pcm_alaw.c",
            "*/src/pcm/pcm_asym.c",
            "*/src/pcm/pcm_copy.c",
            "*/src/pcm/pcm_direct.c",
            "*/src/pcm/pcm_dmix.c",
            "*/src/pcm/pcm_dshare.c",
            "*/src/pcm/pcm_dsnoop.c",
            "*/src/pcm/pcm_empty.c",
            "*/src/pcm/pcm_extplug.c",
            "*/src/pcm/pcm_file.c",
            "*/src/pcm/pcm_generic.c",
            "*/src/pcm/pcm_hooks.c",
            "*/src/pcm/pcm_hw.c",
            "*/src/pcm/pcm_iec958.c",
            "*/src/pcm/pcm_ioplug.c",
            "*/src/pcm/pcm_ladspa.c",
            "*/src/pcm/pcm_lfloat.c",
            "*/src/pcm/pcm_linear.c",
            "*/src/pcm/pcm_meter.c",
            "*/src/pcm/pcm_misc.c",
            "*/src/pcm/pcm_mmap.c",
            "*/src/pcm/pcm_mmap_emul.c",
            "*/src/pcm/pcm_mulaw.c",
            "*/src/pcm/pcm_multi.c",
            "*/src/pcm/pcm_null.c",
            "*/src/pcm/pcm_params.c",
            "*/src/pcm/pcm_plug.c",
            "*/src/pcm/pcm_plugin.c",
            "*/src/pcm/pcm_rate.c",
            "*/src/pcm/pcm_rate_linear.c",
            "*/src/pcm/pcm_route.c",
            "*/src/pcm/pcm_share.c",
            "*/src/pcm/pcm_shm.c",
            "*/src/pcm/pcm_simple.c",
            "*/src/pcm/pcm_softvol.c",
            "*/src/pcm/pcm_symbols.c",
            "*/src/rawmidi/rawmidi.c",
            "*/src/rawmidi/rawmidi_hw.c",
            "*/src/rawmidi/rawmidi_symbols.c",
            "*/src/rawmidi/rawmidi_virt.c",
            "*/src/rawmidi/ump.c",
            "*/src/seq/seq.c",
            "*/src/seq/seq_event.c",
            "*/src/seq/seq_hw.c",
            "*/src/seq/seq_midi_event.c",
            "*/src/seq/seq_old.c",
            "*/src/seq/seq_symbols.c",
            "*/src/seq/seqmid.c",
            "*/src/shmarea.c",
            "*/src/socket.c",
            "*/src/timer/timer.c",
            "*/src/timer/timer_hw.c",
            "*/src/timer/timer_query.c",
            "*/src/timer/timer_query_hw.c",
            "*/src/timer/timer_symbols.c",
            "*/src/topology/builder.c",
            "*/src/topology/channel.c",
            "*/src/topology/ctl.c",
            "*/src/topology/dapm.c",
            "*/src/topology/data.c",
            "*/src/topology/decoder.c",
            "*/src/topology/elem.c",
            "*/src/topology/log.c",
            "*/src/topology/ops.c",
            "*/src/topology/parser.c",
            "*/src/topology/pcm.c",
            "*/src/topology/save.c",
            "*/src/topology/text.c",
            "*/src/ucm/main.c",
            "*/src/ucm/parser.c",
            "*/src/ucm/ucm_cond.c",
            "*/src/ucm/ucm_exec.c",
            "*/src/ucm/ucm_include.c",
            "*/src/ucm/ucm_regex.c",
            "*/src/ucm/ucm_repeat.c",
            "*/src/ucm/ucm_subs.c",
            "*/src/ucm/utils.c",
            "*/src/userfile.c",
            "mcpp_generated/src/plugin_dir.c",
        },
        targets         = { asound = { kind = "shared", soname = "libasound.so.2" } },
        deps            = {},
    },
}
