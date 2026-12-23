-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.libfido2 — libfido2 1.17.0 (BSD-2-Clause), the static library of src/CMakeLists.txt. CBOR, OpenSSL and
-- zlib are the compat packages.
--
-- How it finds devices, as upstream's build does on each system: on Linux it enumerates /sys's hidraw devices
-- through libudev, here compat.libudev (libudev-zero, which reads /sys and needs no daemon), opens /dev/hidraw*
-- and has the NFC backend (netlink); on macOS IOKit; on Windows the HID and SetupAPI libraries, and Windows Hello
-- through webauthn.dll. PC/SC and hidapi are upstream options that are off by default.
--
-- A consumer sees forwarding headers for <fido.h> and <fido/...>; src/, with the internal headers, stays private.
-- The library's internal functions have external linkage; those whose names do not start with fido_ get the prefix
-- fido_x_ (mcpp_generated/rename/), so that no other library's name meets them (cbor_*, blob and es256 helpers, the
-- OpenBSD functions the platform lacks).
--
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libfido2",
    description = "libfido2, FIDO2 and U2F communication with security keys (static)",
    licenses    = { "BSD-2-Clause" },
    repo        = "https://github.com/Yubico/libfido2",
    type        = "package",

    xpm = {
        linux = {
            ["1.17.0"] = {
                url    = {
                    GLOBAL = "https://github.com/Yubico/libfido2/archive/refs/tags/1.17.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/libfido2/releases/download/1.17.0/libfido2-1.17.0.tar.gz",
                },
                sha256 = "ace062d14a482ff9325410ff63d06c8b5fe87e79ebc18dda07add2bc0188c77f",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language        = "c++23",
        import_std      = false,
        c_standard      = "c99",
        license_files   = { "*/LICENSE" },
        include_dirs    = { "mcpp_generated/include", "*/src", "mcpp_generated/rename" },
        private_include_dirs = { "*/src", "mcpp_generated/rename" },
        deps            = {
            ["compat.libcbor"] = "0.15.2",
            ["compat.openssl"] = "~3.5.9",
            ["compat.zlib"]    = "^1.3.2",
        },
        generated_files = {
            ["mcpp_generated/include/fido.h"] = [==[
#include "../../libfido2-1.17.0/src/fido.h"
]==],
            ["mcpp_generated/include/fido/bio.h"] = [==[
#include "../../../libfido2-1.17.0/src/fido/bio.h"
]==],
            ["mcpp_generated/include/fido/config.h"] = [==[
#include "../../../libfido2-1.17.0/src/fido/config.h"
]==],
            ["mcpp_generated/include/fido/credman.h"] = [==[
#include "../../../libfido2-1.17.0/src/fido/credman.h"
]==],
            ["mcpp_generated/include/fido/eddsa.h"] = [==[
#include "../../../libfido2-1.17.0/src/fido/eddsa.h"
]==],
            ["mcpp_generated/include/fido/err.h"] = [==[
#include "../../../libfido2-1.17.0/src/fido/err.h"
]==],
            ["mcpp_generated/include/fido/es256.h"] = [==[
#include "../../../libfido2-1.17.0/src/fido/es256.h"
]==],
            ["mcpp_generated/include/fido/es384.h"] = [==[
#include "../../../libfido2-1.17.0/src/fido/es384.h"
]==],
            ["mcpp_generated/include/fido/param.h"] = [==[
#include "../../../libfido2-1.17.0/src/fido/param.h"
]==],
            ["mcpp_generated/include/fido/rs256.h"] = [==[
#include "../../../libfido2-1.17.0/src/fido/rs256.h"
]==],
            ["mcpp_generated/include/fido/types.h"] = [==[
#include "../../../libfido2-1.17.0/src/fido/types.h"
]==],
            ["mcpp_generated/rename/mcpp_fido_names.h"] = [==[
#define aes128_cbc_dec fido_x_aes128_cbc_dec
#define aes256_cbc_dec fido_x_aes256_cbc_dec
#define aes256_cbc_enc fido_x_aes256_cbc_enc
#define aes256_gcm_dec fido_x_aes256_gcm_dec
#define aes256_gcm_enc fido_x_aes256_gcm_enc
#define cbor_add_bool fido_x_cbor_add_bool
#define cbor_add_bytestring fido_x_cbor_add_bytestring
#define cbor_add_string fido_x_cbor_add_string
#define cbor_add_uv_params fido_x_cbor_add_uv_params
#define cbor_array_append fido_x_cbor_array_append
#define cbor_array_drop fido_x_cbor_array_drop
#define cbor_array_iter fido_x_cbor_array_iter
#define cbor_build_frame fido_x_cbor_build_frame
#define cbor_build_uint fido_x_cbor_build_uint
#define cbor_bytestring_copy fido_x_cbor_bytestring_copy
#define cbor_decode_assert_authdata fido_x_cbor_decode_assert_authdata
#define cbor_decode_attobj fido_x_cbor_decode_attobj
#define cbor_decode_attstmt fido_x_cbor_decode_attstmt
#define cbor_decode_bool fido_x_cbor_decode_bool
#define cbor_decode_cred_authdata fido_x_cbor_decode_cred_authdata
#define cbor_decode_cred_id fido_x_cbor_decode_cred_id
#define cbor_decode_fmt fido_x_cbor_decode_fmt
#define cbor_decode_pubkey fido_x_cbor_decode_pubkey
#define cbor_decode_rp_entity fido_x_cbor_decode_rp_entity
#define cbor_decode_uint64 fido_x_cbor_decode_uint64
#define cbor_decode_user fido_x_cbor_decode_user
#define cbor_encode_assert_ext fido_x_cbor_encode_assert_ext
#define cbor_encode_assert_opt fido_x_cbor_encode_assert_opt
#define cbor_encode_change_pin_auth fido_x_cbor_encode_change_pin_auth
#define cbor_encode_cred_ext fido_x_cbor_encode_cred_ext
#define cbor_encode_cred_opt fido_x_cbor_encode_cred_opt
#define cbor_encode_pin_auth fido_x_cbor_encode_pin_auth
#define cbor_encode_pin_opt fido_x_cbor_encode_pin_opt
#define cbor_encode_pubkey fido_x_cbor_encode_pubkey
#define cbor_encode_pubkey_list fido_x_cbor_encode_pubkey_list
#define cbor_encode_pubkey_param fido_x_cbor_encode_pubkey_param
#define cbor_encode_rp_entity fido_x_cbor_encode_rp_entity
#define cbor_encode_str_array fido_x_cbor_encode_str_array
#define cbor_encode_user_entity fido_x_cbor_encode_user_entity
#define cbor_flatten_vector fido_x_cbor_flatten_vector
#define cbor_map_iter fido_x_cbor_map_iter
#define cbor_parse_reply fido_x_cbor_parse_reply
#define cbor_string_copy fido_x_cbor_string_copy
#define cbor_vector_free fido_x_cbor_vector_free
#define eddsa_pk_decode fido_x_eddsa_pk_decode
#define eddsa_pk_verify_sig fido_x_eddsa_pk_verify_sig
#define eddsa_verify_sig fido_x_eddsa_verify_sig
#define es256_derive_pk fido_x_es256_derive_pk
#define es256_pk_decode fido_x_es256_pk_decode
#define es256_pk_encode fido_x_es256_pk_encode
#define es256_pk_set_x fido_x_es256_pk_set_x
#define es256_pk_set_y fido_x_es256_pk_set_y
#define es256_pk_verify_sig fido_x_es256_pk_verify_sig
#define es256_sk_create fido_x_es256_sk_create
#define es256_sk_free fido_x_es256_sk_free
#define es256_sk_new fido_x_es256_sk_new
#define es256_sk_to_EVP_PKEY fido_x_es256_sk_to_EVP_PKEY
#define es256_verify_sig fido_x_es256_verify_sig
#define es384_pk_decode fido_x_es384_pk_decode
#define es384_pk_verify_sig fido_x_es384_pk_verify_sig
#define es384_verify_sig fido_x_es384_verify_sig
#define freezero fido_x_freezero
#define hkdf_sha256 fido_x_hkdf_sha256
#define iso7816_add fido_x_iso7816_add
#define iso7816_free fido_x_iso7816_free
#define iso7816_len fido_x_iso7816_len
#define iso7816_new fido_x_iso7816_new
#define iso7816_ptr fido_x_iso7816_ptr
#define nfc_is_fido fido_x_nfc_is_fido
#define recallocarray fido_x_recallocarray
#define rs1_verify_sig fido_x_rs1_verify_sig
#define rs256_pk_decode fido_x_rs256_pk_decode
#define rs256_pk_verify_sig fido_x_rs256_pk_verify_sig
#define rs256_verify_sig fido_x_rs256_verify_sig
#define u2f_authenticate fido_x_u2f_authenticate
#define u2f_get_touch_begin fido_x_u2f_get_touch_begin
#define u2f_get_touch_status fido_x_u2f_get_touch_status
#define u2f_register fido_x_u2f_register
#if !defined(__APPLE__)
#define strlcat fido_x_strlcat
#define timingsafe_bcmp fido_x_timingsafe_bcmp
#endif
#if defined(_WIN32)
#define asprintf fido_x_asprintf
#define getpagesize fido_x_getpagesize
#define clock_gettime fido_x_clock_gettime
#define htole32 fido_x_htole32
#define htole64 fido_x_htole64
#endif
#if defined(_WIN32) || defined(__APPLE__)
#define explicit_bzero fido_x_explicit_bzero
#endif
]==],
        },
        cflags          = { "-D_FIDO_INTERNAL", "-D_FIDO_MAJOR=1", "-D_FIDO_MINOR=17", "-D_FIDO_PATCH=0" },
        sources         = {
            "*/src/aes256.c",
            "*/src/assert.c",
            "*/src/authkey.c",
            "*/src/bio.c",
            "*/src/blob.c",
            "*/src/buf.c",
            "*/src/cbor.c",
            "*/src/compress.c",
            "*/src/config.c",
            "*/src/cred.c",
            "*/src/credman.c",
            "*/src/dev.c",
            "*/src/ecdh.c",
            "*/src/eddsa.c",
            "*/src/err.c",
            "*/src/es256.c",
            "*/src/es384.c",
            "*/src/hid.c",
            "*/src/info.c",
            "*/src/io.c",
            "*/src/iso7816.c",
            "*/src/largeblob.c",
            "*/src/log.c",
            "*/src/pin.c",
            "*/src/random.c",
            "*/src/reset.c",
            "*/src/rs1.c",
            "*/src/rs256.c",
            "*/src/time.c",
            "*/src/touch.c",
            "*/src/tpm.c",
            "*/src/types.c",
            "*/src/u2f.c",
            "*/src/util.c",
            "*/openbsd-compat/bsd-asprintf.c",
            "*/openbsd-compat/bsd-getpagesize.c",
            "*/openbsd-compat/clock_gettime.c",
            "*/openbsd-compat/endian_win32.c",
            "*/openbsd-compat/explicit_bzero.c",
            "*/openbsd-compat/explicit_bzero_win32.c",
            "*/openbsd-compat/freezero.c",
            "*/openbsd-compat/recallocarray.c",
            "*/openbsd-compat/strlcat.c",
            "*/openbsd-compat/timingsafe_bcmp.c",
        },
        targets         = { fido2 = { kind = "lib" } },
        linux           = {
            cflags  = { "-D_GNU_SOURCE", "-D_DEFAULT_SOURCE", "-D_POSIX_C_SOURCE=200809L", "-D_BSD_SOURCE",
                        "-DUSE_NFC", "-DHAVE_CBOR_H", "-DHAVE_ENDIAN_H", "-DHAVE_ERR_H", "-DHAVE_OPENSSLV_H", "-DHAVE_SIGNAL_H", "-DHAVE_SYS_RANDOM_H", "-DHAVE_UNISTD_H", "-DHAVE_ASPRINTF", "-DHAVE_CLOCK_GETTIME", "-DHAVE_DEV_URANDOM", "-DHAVE_EXPLICIT_BZERO", "-DHAVE_GETLINE", "-DHAVE_GETOPT", "-DHAVE_GETPAGESIZE", "-DHAVE_GETRANDOM", "-DHAVE_STRSEP", "-DHAVE_SYSCONF" },
            sources = { "*/src/hid_linux.c", "*/src/hid_unix.c", "*/src/netlink.c", "*/src/nfc.c",
                        "*/src/nfc_linux.c" },
            deps    = { ["compat.libudev"] = "1.0.5" },
        },
        macosx          = {
            cflags  = { "-D_DARWIN_C_SOURCE", "-D__STDC_WANT_LIB_EXT1__=1", "-D_POSIX_C_SOURCE=200809L",
                        "-D_BSD_SOURCE", "-DHAVE_CBOR_H", "-DHAVE_ERR_H", "-DHAVE_OPENSSLV_H", "-DHAVE_SIGNAL_H", "-DHAVE_UNISTD_H", "-DHAVE_ARC4RANDOM_BUF", "-DHAVE_ASPRINTF", "-DHAVE_CLOCK_GETTIME", "-DHAVE_DEV_URANDOM", "-DHAVE_GETLINE", "-DHAVE_GETOPT", "-DHAVE_GETPAGESIZE", "-DHAVE_MEMSET_S", "-DHAVE_READPASSPHRASE", "-DHAVE_STRLCAT", "-DHAVE_STRLCPY", "-DHAVE_STRSEP", "-DHAVE_SYSCONF", "-DHAVE_TIMINGSAFE_BCMP" },
            sources = { "*/src/hid_osx.c" },
            ldflags = { "-framework", "IOKit", "-framework", "CoreFoundation" },
        },
        windows         = {
            cflags  = { "-DWIN32_LEAN_AND_MEAN", "-D_WIN32_WINNT=0x0600", "-DUSE_WINHELLO", "-DHAVE_CBOR_H", "-DHAVE_OPENSSLV_H", "-DHAVE_SIGNAL_H" },
            sources = { "*/src/hid_win.c", "*/src/winhello.c" },
            runtime = { libraries = { "wsock32", "ws2_32", "bcrypt", "setupapi", "hid" } },
        },
        target_cfg      = {
            -- musl's ioctl takes an int request.
            ['cfg(env = "musl")'] = { cflags = { "-DHAVE_POSIX_IOCTL" } },
            -- TLS: the keyword for thread-local storage, which upstream's CMakeLists.txt defines.
            ['cfg(compiler = "msvc")'] = { cflags = { "/FImcpp_fido_names.h", "-DTLS=__declspec(thread)" } },
            ['cfg(not(compiler = "msvc"))'] = { cflags = { "-include", "mcpp_fido_names.h", "-DTLS=__thread" } },
        },
    },
}
