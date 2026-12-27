-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.leptonica — Leptonica 1.87.0 (BSD-2-Clause), image processing and image analysis. Every file of src/, as
-- upstream's CMake build. Image formats: BMP, PNM, PS and PDF built in; PNG, GIF, WebP and Deflate on
-- compat.libpng, compat.giflib, compat.libwebp and compat.zlib. JPEG is off (there is no libjpeg package beside the
-- one compat.libjpeg-turbo vendors for itself), and with it TIFF, which upstream's tiffio.c builds only together
-- with JPEG; JPEG 2000 and animated WebP are off too. Their functions report an error. The headers are <leptonica/...>, as installed.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "leptonica",
    description = "Leptonica, image processing and image analysis (static)",
    licenses    = { "BSD-2-Clause" },
    repo        = "https://github.com/DanBloomberg/leptonica",
    type        = "package",

    xpm = {
        linux = {
            ["1.87.0"] = {
                url    = "https://github.com/DanBloomberg/leptonica/releases/download/1.87.0/leptonica-1.87.0.tar.gz",
                sha256 = "c73363397f96eb1295602bf44d708a994ad42046c791bf03ea0505d829bdb6a7",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language             = "c++23",
        import_std           = false,
        -- gnu11: the sources use POSIX names (fmemopen, mkstemp, gmtime_r) that strict C11 hides.
        c_standard           = "gnu11",
        license_files        = { "*/leptonica-license.txt" },
        include_dirs         = { "mcpp_generated/include", "*/src" },
        private_include_dirs = { "*/src" },
        generated_files      = {
            ["mcpp_generated/include/endianness.h"] = [==[
/* What upstream's configure writes: every target of this package is little-endian unless the compiler says not. */
#if !defined (L_BIG_ENDIAN) && !defined (L_LITTLE_ENDIAN)
# ifdef __BIG_ENDIAN__
#  define L_BIG_ENDIAN
# else
#  define L_LITTLE_ENDIAN
# endif
#endif
]==],
            ["mcpp_generated/include/leptonica/allheaders.h"] = [==[
#include "../../../leptonica-1.87.0/src/allheaders.h"
]==],
            ["mcpp_generated/include/leptonica/alltypes.h"] = [==[
#include "../../../leptonica-1.87.0/src/alltypes.h"
]==],
            ["mcpp_generated/include/leptonica/array.h"] = [==[
#include "../../../leptonica-1.87.0/src/array.h"
]==],
            ["mcpp_generated/include/leptonica/array_internal.h"] = [==[
#include "../../../leptonica-1.87.0/src/array_internal.h"
]==],
            ["mcpp_generated/include/leptonica/arrayaccess.h"] = [==[
#include "../../../leptonica-1.87.0/src/arrayaccess.h"
]==],
            ["mcpp_generated/include/leptonica/bbuffer.h"] = [==[
#include "../../../leptonica-1.87.0/src/bbuffer.h"
]==],
            ["mcpp_generated/include/leptonica/bilateral.h"] = [==[
#include "../../../leptonica-1.87.0/src/bilateral.h"
]==],
            ["mcpp_generated/include/leptonica/bmf.h"] = [==[
#include "../../../leptonica-1.87.0/src/bmf.h"
]==],
            ["mcpp_generated/include/leptonica/bmfdata.h"] = [==[
#include "../../../leptonica-1.87.0/src/bmfdata.h"
]==],
            ["mcpp_generated/include/leptonica/bmp.h"] = [==[
#include "../../../leptonica-1.87.0/src/bmp.h"
]==],
            ["mcpp_generated/include/leptonica/ccbord.h"] = [==[
#include "../../../leptonica-1.87.0/src/ccbord.h"
]==],
            ["mcpp_generated/include/leptonica/ccbord_internal.h"] = [==[
#include "../../../leptonica-1.87.0/src/ccbord_internal.h"
]==],
            ["mcpp_generated/include/leptonica/colorfill.h"] = [==[
#include "../../../leptonica-1.87.0/src/colorfill.h"
]==],
            ["mcpp_generated/include/leptonica/dewarp.h"] = [==[
#include "../../../leptonica-1.87.0/src/dewarp.h"
]==],
            ["mcpp_generated/include/leptonica/environ.h"] = [==[
#include "../../../leptonica-1.87.0/src/environ.h"
]==],
            ["mcpp_generated/include/leptonica/gplot.h"] = [==[
#include "../../../leptonica-1.87.0/src/gplot.h"
]==],
            ["mcpp_generated/include/leptonica/hashmap.h"] = [==[
#include "../../../leptonica-1.87.0/src/hashmap.h"
]==],
            ["mcpp_generated/include/leptonica/heap.h"] = [==[
#include "../../../leptonica-1.87.0/src/heap.h"
]==],
            ["mcpp_generated/include/leptonica/imageio.h"] = [==[
#include "../../../leptonica-1.87.0/src/imageio.h"
]==],
            ["mcpp_generated/include/leptonica/jbclass.h"] = [==[
#include "../../../leptonica-1.87.0/src/jbclass.h"
]==],
            ["mcpp_generated/include/leptonica/leptwin.h"] = [==[
#include "../../../leptonica-1.87.0/src/leptwin.h"
]==],
            ["mcpp_generated/include/leptonica/list.h"] = [==[
#include "../../../leptonica-1.87.0/src/list.h"
]==],
            ["mcpp_generated/include/leptonica/morph.h"] = [==[
#include "../../../leptonica-1.87.0/src/morph.h"
]==],
            ["mcpp_generated/include/leptonica/pix.h"] = [==[
#include "../../../leptonica-1.87.0/src/pix.h"
]==],
            ["mcpp_generated/include/leptonica/pix_internal.h"] = [==[
#include "../../../leptonica-1.87.0/src/pix_internal.h"
]==],
            ["mcpp_generated/include/leptonica/ptra.h"] = [==[
#include "../../../leptonica-1.87.0/src/ptra.h"
]==],
            ["mcpp_generated/include/leptonica/queue.h"] = [==[
#include "../../../leptonica-1.87.0/src/queue.h"
]==],
            ["mcpp_generated/include/leptonica/rbtree.h"] = [==[
#include "../../../leptonica-1.87.0/src/rbtree.h"
]==],
            ["mcpp_generated/include/leptonica/readbarcode.h"] = [==[
#include "../../../leptonica-1.87.0/src/readbarcode.h"
]==],
            ["mcpp_generated/include/leptonica/recog.h"] = [==[
#include "../../../leptonica-1.87.0/src/recog.h"
]==],
            ["mcpp_generated/include/leptonica/regutils.h"] = [==[
#include "../../../leptonica-1.87.0/src/regutils.h"
]==],
            ["mcpp_generated/include/leptonica/stack.h"] = [==[
#include "../../../leptonica-1.87.0/src/stack.h"
]==],
            ["mcpp_generated/include/leptonica/stringcode.h"] = [==[
#include "../../../leptonica-1.87.0/src/stringcode.h"
]==],
            ["mcpp_generated/include/leptonica/sudoku.h"] = [==[
#include "../../../leptonica-1.87.0/src/sudoku.h"
]==],
            ["mcpp_generated/include/leptonica/watershed.h"] = [==[
#include "../../../leptonica-1.87.0/src/watershed.h"
]==],
        },
        sources              = {
            "*/src/adaptmap.c",
            "*/src/affine.c",
            "*/src/affinecompose.c",
            "*/src/arrayaccess.c",
            "*/src/bardecode.c",
            "*/src/baseline.c",
            "*/src/bbuffer.c",
            "*/src/bilateral.c",
            "*/src/bilinear.c",
            "*/src/binarize.c",
            "*/src/binexpand.c",
            "*/src/binreduce.c",
            "*/src/blend.c",
            "*/src/bmf.c",
            "*/src/bmpio.c",
            "*/src/bmpiostub.c",
            "*/src/bootnumgen1.c",
            "*/src/bootnumgen2.c",
            "*/src/bootnumgen3.c",
            "*/src/bootnumgen4.c",
            "*/src/boxbasic.c",
            "*/src/boxfunc1.c",
            "*/src/boxfunc2.c",
            "*/src/boxfunc3.c",
            "*/src/boxfunc4.c",
            "*/src/boxfunc5.c",
            "*/src/bytearray.c",
            "*/src/ccbord.c",
            "*/src/ccthin.c",
            "*/src/checkerboard.c",
            "*/src/classapp.c",
            "*/src/colorcontent.c",
            "*/src/colorfill.c",
            "*/src/coloring.c",
            "*/src/colormap.c",
            "*/src/colormorph.c",
            "*/src/colorquant1.c",
            "*/src/colorquant2.c",
            "*/src/colorseg.c",
            "*/src/colorspace.c",
            "*/src/compare.c",
            "*/src/conncomp.c",
            "*/src/convertfiles.c",
            "*/src/convolve.c",
            "*/src/correlscore.c",
            "*/src/dewarp1.c",
            "*/src/dewarp2.c",
            "*/src/dewarp3.c",
            "*/src/dewarp4.c",
            "*/src/dnabasic.c",
            "*/src/dnafunc1.c",
            "*/src/dnahash.c",
            "*/src/dwacomb.2.c",
            "*/src/dwacomblow.2.c",
            "*/src/edge.c",
            "*/src/encoding.c",
            "*/src/enhance.c",
            "*/src/fhmtauto.c",
            "*/src/fhmtgen.1.c",
            "*/src/fhmtgenlow.1.c",
            "*/src/finditalic.c",
            "*/src/flipdetect.c",
            "*/src/fmorphauto.c",
            "*/src/fmorphgen.1.c",
            "*/src/fmorphgenlow.1.c",
            "*/src/fpix1.c",
            "*/src/fpix2.c",
            "*/src/gifio.c",
            "*/src/gifiostub.c",
            "*/src/gplot.c",
            "*/src/graphics.c",
            "*/src/graymorph.c",
            "*/src/grayquant.c",
            "*/src/hashmap.c",
            "*/src/heap.c",
            "*/src/jbclass.c",
            "*/src/jp2kheader.c",
            "*/src/jp2kheaderstub.c",
            "*/src/jp2kio.c",
            "*/src/jp2kiostub.c",
            "*/src/jpegio.c",
            "*/src/jpegiostub.c",
            "*/src/kernel.c",
            "*/src/leptwin.c",
            "*/src/libversions.c",
            "*/src/list.c",
            "*/src/map.c",
            "*/src/maze.c",
            "*/src/morph.c",
            "*/src/morphapp.c",
            "*/src/morphdwa.c",
            "*/src/morphseq.c",
            "*/src/numabasic.c",
            "*/src/numafunc1.c",
            "*/src/numafunc2.c",
            "*/src/pageseg.c",
            "*/src/paintcmap.c",
            "*/src/parseprotos.c",
            "*/src/partify.c",
            "*/src/partition.c",
            "*/src/pdfapp.c",
            "*/src/pdfappstub.c",
            "*/src/pdfio1.c",
            "*/src/pdfio1stub.c",
            "*/src/pdfio2.c",
            "*/src/pdfio2stub.c",
            "*/src/pix1.c",
            "*/src/pix2.c",
            "*/src/pix3.c",
            "*/src/pix4.c",
            "*/src/pix5.c",
            "*/src/pixabasic.c",
            "*/src/pixacc.c",
            "*/src/pixafunc1.c",
            "*/src/pixafunc2.c",
            "*/src/pixalloc.c",
            "*/src/pixarith.c",
            "*/src/pixcomp.c",
            "*/src/pixconv.c",
            "*/src/pixlabel.c",
            "*/src/pixtiling.c",
            "*/src/pngio.c",
            "*/src/pngiostub.c",
            "*/src/pnmio.c",
            "*/src/pnmiostub.c",
            "*/src/projective.c",
            "*/src/psio1.c",
            "*/src/psio1stub.c",
            "*/src/psio2.c",
            "*/src/psio2stub.c",
            "*/src/ptabasic.c",
            "*/src/ptafunc1.c",
            "*/src/ptafunc2.c",
            "*/src/ptra.c",
            "*/src/quadtree.c",
            "*/src/queue.c",
            "*/src/rank.c",
            "*/src/rbtree.c",
            "*/src/readbarcode.c",
            "*/src/readfile.c",
            "*/src/recogbasic.c",
            "*/src/recogdid.c",
            "*/src/recogident.c",
            "*/src/recogtrain.c",
            "*/src/regutils.c",
            "*/src/renderpdf.c",
            "*/src/rop.c",
            "*/src/roplow.c",
            "*/src/rotate.c",
            "*/src/rotateam.c",
            "*/src/rotateorth.c",
            "*/src/rotateshear.c",
            "*/src/runlength.c",
            "*/src/sarray1.c",
            "*/src/sarray2.c",
            "*/src/scale1.c",
            "*/src/scale2.c",
            "*/src/seedfill.c",
            "*/src/sel1.c",
            "*/src/sel2.c",
            "*/src/selgen.c",
            "*/src/shear.c",
            "*/src/skew.c",
            "*/src/spixio.c",
            "*/src/stack.c",
            "*/src/stringcode.c",
            "*/src/strokes.c",
            "*/src/sudoku.c",
            "*/src/textops.c",
            "*/src/tiffio.c",
            "*/src/tiffiostub.c",
            "*/src/utils1.c",
            "*/src/utils2.c",
            "*/src/warper.c",
            "*/src/watershed.c",
            "*/src/webpanimio.c",
            "*/src/webpanimiostub.c",
            "*/src/webpio.c",
            "*/src/webpiostub.c",
            "*/src/writefile.c",
            "*/src/zlibmem.c",
            "*/src/zlibmemstub.c",
        },
        cflags               = { "-DHAVE_LIBJPEG=0", "-DHAVE_LIBPNG=1", "-DHAVE_LIBTIFF=0", "-DHAVE_LIBZ=1", "-DHAVE_LIBGIF=1", "-DHAVE_LIBWEBP=1", "-DHAVE_LIBWEBP_ANIM=0", "-DHAVE_LIBJP2K=0", },
        targets              = { leptonica = { kind = "lib" } },
        deps                 = {
            ["compat.zlib"] = "^1.3.2", ["compat.libpng"] = "^1.6.43", ["compat.giflib"] = "^5.2.2", ["compat.libwebp"] = "^1.5.0",
        },
        linux = {
            ldflags = { "-lm" },
        },
        windows = {
            cflags  = { "-D_CRT_SECURE_NO_WARNINGS", "-D_CRT_NONSTDC_NO_WARNINGS" },
            runtime = { libraries = { "gdi32", "user32" } },
        },
        -- mcpp does not pass c_standard to cl.exe.
        target_cfg = { ["cfg(compiler = \"msvc\")"] = { cflags = { "/std:c17" } } },
    },
}
