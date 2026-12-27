-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- qpdf, the PDF transformation library (libqpdf, not the qpdf program): the sources of upstream's libqpdf/CMakeLists.txt,
-- built statically with the native crypto provider only (upstream's OpenSSL and GnuTLS providers are left out), without
-- Zopfli, and with QTC (the test-coverage trace of upstream's test suite) compiled out, as upstream's CMake does by
-- default. qpdf-config.h is written out below; the platform decides inside it what upstream's CMake tries to compile.
--
-- zlib is compat.zlib. libjpeg is the one the collection already ships: mcpplibs.mwrap.libjpeg_turbo, which builds the
-- whole libjpeg-turbo, the libjpeg API of <jpeglib.h> included. A second descriptor for libjpeg would put two copies of
-- jpeg_* into a program that also turns the libjpeg_turbo feature on. <qpdf/Pl_DCT.hh> includes <jpeglib.h>, so a
-- consumer sees that package's headers too.
--
-- include/ holds upstream's public headers (all under qpdf/); libqpdf/ and the generated configuration are private.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "qpdf",
    description = "qpdf 12.4.4, structural transformation and encryption of PDF files (static libqpdf, native crypto)",
    licenses    = { "Apache-2.0" },
    repo        = "https://github.com/qpdf/qpdf",
    type        = "package",

    xpm = {
        linux = {
            ["12.4.4"] = {
                url = {
                    GLOBAL = "https://github.com/qpdf/qpdf/releases/download/v12.4.4/qpdf-12.4.4.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/qpdf/releases/download/12.4.4/qpdf-12.4.4.tar.gz",
                },
                sha256 = "a01a144904e591f075ffb9e9e559efb52996279badd88ac46d662d3bbc5e36ef",
                -- 1: added CN mirror (gitcode mcpp-res-1); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language             = "c++23",
        import_std           = false,
        c_standard           = "c11",
        license_files        = { "*/LICENSE.txt", "*/NOTICE.md", "*/Artistic-2.0" },
        include_dirs         = { "*/include", "*/libqpdf", "mcpp_generated" },
        private_include_dirs = { "*/libqpdf", "mcpp_generated" },
        cflags               = { "-DQPDF_DISABLE_QTC=1" },
        cxxflags             = { "-DQPDF_DISABLE_QTC=1" },
        windows              = {
            -- the system's random numbers (CryptGenRandom)
            runtime = { libraries = { "advapi32" } },
        },
        sources              = {
            "*/libqpdf/BitStream.cc",
            "*/libqpdf/BitWriter.cc",
            "*/libqpdf/Buffer.cc",
            "*/libqpdf/BufferInputSource.cc",
            "*/libqpdf/ClosedFileInputSource.cc",
            "*/libqpdf/ContentNormalizer.cc",
            "*/libqpdf/CryptoRandomDataProvider.cc",
            "*/libqpdf/FileInputSource.cc",
            "*/libqpdf/InputSource.cc",
            "*/libqpdf/InsecureRandomDataProvider.cc",
            "*/libqpdf/JSON.cc",
            "*/libqpdf/JSONHandler.cc",
            "*/libqpdf/MD5.cc",
            "*/libqpdf/NNTree.cc",
            "*/libqpdf/OffsetInputSource.cc",
            "*/libqpdf/PDFVersion.cc",
            "*/libqpdf/Pipeline.cc",
            "*/libqpdf/Pl_AES_PDF.cc",
            "*/libqpdf/Pl_ASCII85Decoder.cc",
            "*/libqpdf/Pl_ASCIIHexDecoder.cc",
            "*/libqpdf/Pl_Base64.cc",
            "*/libqpdf/Pl_Buffer.cc",
            "*/libqpdf/Pl_Concatenate.cc",
            "*/libqpdf/Pl_Count.cc",
            "*/libqpdf/Pl_DCT.cc",
            "*/libqpdf/Pl_Discard.cc",
            "*/libqpdf/Pl_Flate.cc",
            "*/libqpdf/Pl_Function.cc",
            "*/libqpdf/Pl_LZWDecoder.cc",
            "*/libqpdf/Pl_OStream.cc",
            "*/libqpdf/Pl_PNGFilter.cc",
            "*/libqpdf/Pl_QPDFTokenizer.cc",
            "*/libqpdf/Pl_RC4.cc",
            "*/libqpdf/Pl_RunLength.cc",
            "*/libqpdf/Pl_SHA2.cc",
            "*/libqpdf/Pl_StdioFile.cc",
            "*/libqpdf/Pl_String.cc",
            "*/libqpdf/Pl_TIFFPredictor.cc",
            "*/libqpdf/QPDF.cc",
            "*/libqpdf/QPDFAcroFormDocumentHelper.cc",
            "*/libqpdf/QPDFAnnotationObjectHelper.cc",
            "*/libqpdf/QPDFArgParser.cc",
            "*/libqpdf/QPDFCryptoProvider.cc",
            "*/libqpdf/QPDFDocumentHelper.cc",
            "*/libqpdf/QPDFEFStreamObjectHelper.cc",
            "*/libqpdf/QPDFEmbeddedFileDocumentHelper.cc",
            "*/libqpdf/QPDFExc.cc",
            "*/libqpdf/QPDFFileSpecObjectHelper.cc",
            "*/libqpdf/QPDFFormFieldObjectHelper.cc",
            "*/libqpdf/QPDFJob.cc",
            "*/libqpdf/QPDFJob_argv.cc",
            "*/libqpdf/QPDFJob_config.cc",
            "*/libqpdf/QPDFJob_json.cc",
            "*/libqpdf/QPDFLogger.cc",
            "*/libqpdf/QPDFMatrix.cc",
            "*/libqpdf/QPDFObject.cc",
            "*/libqpdf/QPDFObjectHandle.cc",
            "*/libqpdf/QPDFObjectHelper.cc",
            "*/libqpdf/QPDFOutlineDocumentHelper.cc",
            "*/libqpdf/QPDFOutlineObjectHelper.cc",
            "*/libqpdf/QPDFPageLabelDocumentHelper.cc",
            "*/libqpdf/QPDFPageObjectHelper.cc",
            "*/libqpdf/QPDFParser.cc",
            "*/libqpdf/QPDFStreamFilter.cc",
            "*/libqpdf/QPDFSystemError.cc",
            "*/libqpdf/QPDFTokenizer.cc",
            "*/libqpdf/QPDFUsage.cc",
            "*/libqpdf/QPDFWriter.cc",
            "*/libqpdf/QPDF_Array.cc",
            "*/libqpdf/QPDF_Dictionary.cc",
            "*/libqpdf/QPDF_Stream.cc",
            "*/libqpdf/QPDF_String.cc",
            "*/libqpdf/QPDF_encryption.cc",
            "*/libqpdf/QPDF_json.cc",
            "*/libqpdf/QPDF_linearization.cc",
            "*/libqpdf/QPDF_objects.cc",
            "*/libqpdf/QPDF_pages.cc",
            "*/libqpdf/QTC.cc",
            "*/libqpdf/QUtil.cc",
            "*/libqpdf/RC4.cc",
            "*/libqpdf/ResourceFinder.cc",
            "*/libqpdf/SecureRandomDataProvider.cc",
            "*/libqpdf/SF_FlateLzwDecode.cc",
            "*/libqpdf/global.cc",
            "*/libqpdf/qpdf-c.cc",
            "*/libqpdf/qpdfjob-c.cc",
            "*/libqpdf/qpdflogger-c.cc",
            "*/libqpdf/AES_PDF_native.cc",
            "*/libqpdf/MD5_native.cc",
            "*/libqpdf/QPDFCrypto_native.cc",
            "*/libqpdf/RC4_native.cc",
            "*/libqpdf/SHA2_native.cc",
            "*/libqpdf/rijndael.cc",
            "*/libqpdf/sha2.c",
            "*/libqpdf/sha2big.c",
        },
        generated_files      = {
            ["mcpp_generated/qpdf/qpdf-config.h"] = [==[
/* qpdf-config.h as upstream's CMake writes it from libqpdf/qpdf/qpdf-config.h.in for the build described in
 * compat.qpdf: native crypto only, no Zopfli. */
#ifndef MWRAP_QPDF_CONFIG_H
#define MWRAP_QPDF_CONFIG_H

#define DEFAULT_CRYPTO "native"
#define USE_CRYPTO_NATIVE 1
#define HAVE_INTTYPES_H 1
#define HAVE_STDINT_H 1

#if !defined(_WIN32)
#include <stdlib.h> /* __GLIBC__ */
#define HAVE_FSEEKO 1
#define HAVE_LOCALTIME_R 1
#define HAVE_RANDOM 1
#define HAVE_TM_GMTOFF 1
#if defined(__GLIBC__)
#define HAVE_MALLOC_INFO 1
#define HAVE_OPEN_MEMSTREAM 1
#endif
#endif

#endif
]==],
        },
        targets              = { ["qpdf"] = { kind = "lib" } },
        deps                 = { ["compat.zlib"] = "^1.3.2", ["mcpplibs.mwrap.libjpeg_turbo"] = "3.2.1.2" },
    },
}
