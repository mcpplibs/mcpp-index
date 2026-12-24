-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.libssh — libssh 0.12.2 (LGPL-2.1-or-later), the SSH library for clients and servers, with SFTP. The sources
-- and options are those of upstream's CMake build by default, with the OpenSSL backend on compat.openssl (the
-- mbed TLS backend needs MBEDTLS_THREADING_C, which compat.mbedtls does not set) and zlib compression on compat.zlib.
-- GSSAPI, FIDO2, PKCS#11 and NaCl are off. config.h and libssh/libssh_version.h are written from upstream's templates.
-- The C++ wrapper header libsshpp.hpp is in the include directory and not part of the module.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libssh",
    description = "libssh, the SSH client and server library with SFTP (static)",
    licenses    = { "LGPL-2.1-or-later" },
    repo        = "https://git.libssh.org/projects/libssh.git",
    type        = "package",

    xpm = {
        linux = {
            ["0.12.2"] = {
                url    = "https://www.libssh.org/files/0.12/libssh-0.12.2.tar.xz",
                sha256 = "49560f677d96e3706a904ac2de1116e25f3680937d51e5c92198fcba4a1c1e9f",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language             = "c++23",
        import_std           = false,
        c_standard           = "c11",
        license_files        = { "*/COPYING", "*/BSD" },
        include_dirs         = { "mcpp_generated/include", "mcpp_generated/private", "*/include" },
        private_include_dirs = { "mcpp_generated/private" },
        generated_files      = {
            ["mcpp_generated/private/config.h"] = [==[
/* libssh 0.12.2: config.h.cmake filled in for compat.libssh (CMake's default options, OpenSSL). */
#ifndef MCPP_LIBSSH_CONFIG_H
#define MCPP_LIBSSH_CONFIG_H
#define PACKAGE "libssh"
#define VERSION "0.12.2"
#define SYSCONFDIR "etc"
#define BINARYDIR "."
#define SOURCEDIR "."
#if defined(_WIN32)
#define GLOBAL_CONF_DIR "C:/ProgramData/ssh"
#else
#define GLOBAL_CONF_DIR "/etc/ssh"
#endif
#define USR_GLOBAL_CONF_DIR "/usr/etc/ssh"
#define GLOBAL_BIND_CONFIG GLOBAL_CONF_DIR "/libssh_server_config"
#define USR_GLOBAL_BIND_CONFIG USR_GLOBAL_CONF_DIR "/libssh_server_config"
#define GLOBAL_CLIENT_CONFIG GLOBAL_CONF_DIR "/ssh_config"
#define USR_GLOBAL_CLIENT_CONFIG USR_GLOBAL_CONF_DIR "/ssh_config"
#define HAVE_STDINT_H 1
#define HAVE_OPENSSL_AES_H 1
#define HAVE_OPENSSL_DES_H 1
#define HAVE_OPENSSL_ECDH_H 1
#define HAVE_OPENSSL_EC_H 1
#define HAVE_OPENSSL_ECDSA_H 1
#define HAVE_OPENSSL_ECC 1
#define HAVE_ECC 1
#define HAVE_OPENSSL_EVP_CHACHA20 1
#define HAVE_OPENSSL_EVP_KDF_CTX 1
#define HAVE_SNPRINTF 1
#define HAVE_VSNPRINTF 1
#define HAVE_ISBLANK 1
#define HAVE_STRNCPY 1
#define HAVE_GETADDRINFO 1
#define HAVE_SELECT 1
#define HAVE_STRTOULL 1
#define HAVE_OPENSSL_MLKEM 1
#define HAVE_MLKEM1024 1
#define HAVE_LIBCRYPTO 1
#define HAVE_COMPILER__FUNC__ 1
#define WITH_ZLIB 1
#define WITH_SFTP 1
#define WITH_SERVER 1
#define WITH_GEX 1
#define WITH_PCAP 1
#define DEBUG_CALLTRACE 1
#if defined(_WIN32)
#define HAVE_IO_H 1
#define HAVE_WSPIAPI_H 1
#define HAVE__SNPRINTF_S 1
#define HAVE__VSNPRINTF_S 1
#define HAVE_NTOHLL 1
#define HAVE_HTONLL 1
#define HAVE__STRTOUI64 1
#define HAVE_SECURE_ZERO_MEMORY 1
#define HAVE_MSC_THREAD_LOCAL_STORAGE 1
#define HAVE_COMPILER__FUNCTION__ 1
#else
#define HAVE_ARPA_INET_H 1
#define HAVE_GLOB_H 1
#define HAVE_SYS_TIME_H 1
#define HAVE_TERMIOS_H 1
#define HAVE_UNISTD_H 1
#define HAVE_IFADDRS_H 1
#define HAVE_PTHREAD_H 1
#define HAVE_GLOB_GL_FLAGS_MEMBER 1
#define HAVE_STRNDUP 1
#define HAVE_CFMAKERAW 1
#define HAVE_POLL 1
#define HAVE_CLOCK_GETTIME 1
#define HAVE_GLOB 1
#define HAVE_PTHREAD 1
#define HAVE_GCC_THREAD_LOCAL_STORAGE 1
#define HAVE_FALLTHROUGH_ATTRIBUTE 1
#define HAVE_UNUSED_ATTRIBUTE 1
#define HAVE_CONSTRUCTOR_ATTRIBUTE 1
#define HAVE_DESTRUCTOR_ATTRIBUTE 1
#define HAVE_GCC_VOLATILE_MEMORY_PROTECTION 1
#define WITH_EXEC 1
#if defined(__APPLE__)
#define HAVE_UTIL_H 1
#define HAVE_NTOHLL 1
#define HAVE_HTONLL 1
#define HAVE_MEMSET_S 1
#else
#define HAVE_PTY_H 1
#define HAVE_UTMP_H 1
#define HAVE_EXPLICIT_BZERO 1
#endif
#endif
#endif
]==],
            ["mcpp_generated/include/libssh/libssh_version.h"] = [==[
/*
 * This file is part of the SSH Library
 *
 * Copyright (c) 2020 by Heiko Thiery
 *
 * This library is free software; you can redistribute it and/or
 * modify it under the terms of the GNU Lesser General Public
 * License as published by the Free Software Foundation; either
 * version 2.1 of the License, or (at your option) any later version.
 *
 * This library is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
 * Lesser General Public License for more details.
 *
 * You should have received a copy of the GNU Lesser General Public
 * License along with this library; if not, write to the Free Software
 * Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston, MA 02110-1301 USA
 */

#ifndef _LIBSSH_VERSION_H
#define _LIBSSH_VERSION_H

/* libssh version macros */
#define SSH_VERSION_INT(a, b, c) ((a) << 16 | (b) << 8 | (c))
#define SSH_VERSION_DOT(a, b, c) a ##.## b ##.## c
#define SSH_VERSION(a, b, c) SSH_VERSION_DOT(a, b, c)

/* libssh version */
#define LIBSSH_VERSION_MAJOR  0
#define LIBSSH_VERSION_MINOR  12
#define LIBSSH_VERSION_MICRO  2

#define LIBSSH_VERSION_INT SSH_VERSION_INT(LIBSSH_VERSION_MAJOR, \
                                           LIBSSH_VERSION_MINOR, \
                                           LIBSSH_VERSION_MICRO)
#define LIBSSH_VERSION     SSH_VERSION(LIBSSH_VERSION_MAJOR, \
                                       LIBSSH_VERSION_MINOR, \
                                       LIBSSH_VERSION_MICRO)

#endif /* _LIBSSH_VERSION_H */
]==],
        },
        sources              = {
            "*/src/agent.c",
            "*/src/auth.c",
            "*/src/base64.c",
            "*/src/bignum.c",
            "*/src/buffer.c",
            "*/src/callbacks.c",
            "*/src/channels.c",
            "*/src/client.c",
            "*/src/config.c",
            "*/src/connect.c",
            "*/src/connector.c",
            "*/src/crypto_common.c",
            "*/src/curve25519.c",
            "*/src/sntrup761.c",
            "*/src/dh.c",
            "*/src/ecdh.c",
            "*/src/error.c",
            "*/src/getpass.c",
            "*/src/gzip.c",
            "*/src/hybrid_mlkem.c",
            "*/src/init.c",
            "*/src/kdf.c",
            "*/src/kex.c",
            "*/src/known_hosts.c",
            "*/src/knownhosts.c",
            "*/src/legacy.c",
            "*/src/log.c",
            "*/src/match.c",
            "*/src/messages.c",
            "*/src/misc.c",
            "*/src/mlkem.c",
            "*/src/options.c",
            "*/src/packet.c",
            "*/src/packet_cb.c",
            "*/src/packet_crypt.c",
            "*/src/pcap.c",
            "*/src/pki.c",
            "*/src/pki_context.c",
            "*/src/pki_container_openssh.c",
            "*/src/poll.c",
            "*/src/session.c",
            "*/src/scp.c",
            "*/src/socket.c",
            "*/src/string.c",
            "*/src/threads.c",
            "*/src/ttyopts.c",
            "*/src/wrapper.c",
            "*/src/external/bcrypt_pbkdf.c",
            "*/src/external/blowfish.c",
            "*/src/config_parser.c",
            "*/src/token.c",
            "*/src/pki_ed25519_common.c",
            "*/src/threads/libcrypto.c",
            "*/src/pki_crypto.c",
            "*/src/ecdh_crypto.c",
            "*/src/curve25519_crypto.c",
            "*/src/getrandom_crypto.c",
            "*/src/md_crypto.c",
            "*/src/libcrypto.c",
            "*/src/dh_crypto.c",
            "*/src/external/sntrup761.c",
            "*/src/mlkem_crypto.c",
            "*/src/sftp.c",
            "*/src/sftp_common.c",
            "*/src/sftp_aio.c",
            "*/src/sftpserver.c",
            "*/src/server.c",
            "*/src/bind.c",
            "*/src/bind_config.c",
            "*/src/dh-gex.c",
            "*/src/threads/noop.c",
        },
        -- LIBSSH_STATIC is the consumer's too: without it <libssh/libssh.h> declares every name
        -- __declspec(dllimport) on Windows.
        features             = {
            ["default"]   = { implies = { "staticlib" } },
            ["staticlib"] = { defines = { "LIBSSH_STATIC" } },
        },
        cflags               = {
            "-DBlowfish_decipher=libssh_Blowfish_decipher",
            "-DBlowfish_encipher=libssh_Blowfish_encipher",
            "-DBlowfish_expand0state=libssh_Blowfish_expand0state",
            "-DBlowfish_expandstate=libssh_Blowfish_expandstate",
            "-DBlowfish_initstate=libssh_Blowfish_initstate",
            "-DBlowfish_stream2word=libssh_Blowfish_stream2word",
            "-DMLKEM1024_INFO=libssh_MLKEM1024_INFO",
            "-DMLKEM768_INFO=libssh_MLKEM768_INFO",
            "-Dbase64_to_bin=libssh_base64_to_bin",
            "-Dbcrypt_pbkdf=libssh_bcrypt_pbkdf",
            "-Dbin_to_base64=libssh_bin_to_base64",
            "-Dbuffer_add_attributes=libssh_buffer_add_attributes",
            "-Dburn_free=libssh_burn_free",
            "-Dchannel_default_bufferize=libssh_channel_default_bufferize",
            "-Dchannel_rcv_change_window=libssh_channel_rcv_change_window",
            "-Dchannel_rcv_close=libssh_channel_rcv_close",
            "-Dchannel_rcv_data=libssh_channel_rcv_data",
            "-Dchannel_rcv_eof=libssh_channel_rcv_eof",
            "-Dchannel_rcv_request=libssh_channel_rcv_request",
            "-Dcompress_buffer=libssh_compress_buffer",
            "-Dcompress_cleanup=libssh_compress_cleanup",
            "-Dcrypt_set_algorithms_client=libssh_crypt_set_algorithms_client",
            "-Dcrypt_set_algorithms_server=libssh_crypt_set_algorithms_server",
            "-Dcrypto_free=libssh_crypto_free",
            "-Dcrypto_new=libssh_crypto_new",
            "-Dcrypto_thread_finalize=libssh_crypto_thread_finalize",
            "-Dcrypto_thread_init=libssh_crypto_thread_init",
            "-Dcurve25519_do_create_k=libssh_curve25519_do_create_k",
            "-Ddecompress_buffer=libssh_decompress_buffer",
            "-Ddh_handshake=libssh_dh_handshake",
            "-Decdh_build_k=libssh_ecdh_build_k",
            "-Dencode_current_tty_opts=libssh_encode_current_tty_opts",
            "-Devp_build_pkey=libssh_evp_build_pkey",
            "-Devp_dup_ecdsa_pkey=libssh_evp_dup_ecdsa_pkey",
            "-Devp_dup_ed25519_pkey=libssh_evp_dup_ed25519_pkey",
            "-Devp_dup_rsa_pkey=libssh_evp_dup_rsa_pkey",
            "-Dextended_handlers=libssh_extended_handlers",
            "-Dhmac_digest_len=libssh_hmac_digest_len",
            "-Dhmac_final=libssh_hmac_final",
            "-Dhmac_init=libssh_hmac_init",
            "-Dhmac_update=libssh_hmac_update",
            "-Dis_ssh_initialized=libssh_is_ssh_initialized",
            "-Dkex_type_to_mlkem_info=libssh_kex_type_to_mlkem_info",
            "-Dmatch_cidr_address_list=libssh_match_cidr_address_list",
            "-Dmatch_group=libssh_match_group",
            "-Dmatch_hostname=libssh_match_hostname",
            "-Dmatch_pattern_list=libssh_match_pattern_list",
            "-Dmd5=libssh_md5",
            "-Dmd5_ctx_free=libssh_md5_ctx_free",
            "-Dmd5_final=libssh_md5_final",
            "-Dmd5_init=libssh_md5_init",
            "-Dmd5_update=libssh_md5_update",
            "-Dmessage_handlers=libssh_message_handlers",
            "-Dparse_status_msg=libssh_parse_status_msg",
            "-Dpki_buffer_pack_sk_priv_data=libssh_pki_buffer_pack_sk_priv_data",
            "-Dpki_buffer_unpack_sk_priv_data=libssh_pki_buffer_unpack_sk_priv_data",
            "-Dpki_do_sign=libssh_pki_do_sign",
            "-Dpki_ed25519_signature_to_blob=libssh_pki_ed25519_signature_to_blob",
            "-Dpki_import_privkey_buffer=libssh_pki_import_privkey_buffer",
            "-Dpki_key_check_hash_compatible=libssh_pki_key_check_hash_compatible",
            "-Dpki_key_clean=libssh_pki_key_clean",
            "-Dpki_key_compare=libssh_pki_key_compare",
            "-Dpki_key_dup=libssh_pki_key_dup",
            "-Dpki_key_dup_common_init=libssh_pki_key_dup_common_init",
            "-Dpki_key_ecdsa_nid_from_name=libssh_pki_key_ecdsa_nid_from_name",
            "-Dpki_key_ecdsa_nid_to_name=libssh_pki_key_ecdsa_nid_to_name",
            "-Dpki_key_ecgroup_name_to_nid=libssh_pki_key_ecgroup_name_to_nid",
            "-Dpki_key_generate_ecdsa=libssh_pki_key_generate_ecdsa",
            "-Dpki_key_generate_ed25519=libssh_pki_key_generate_ed25519",
            "-Dpki_key_generate_rsa=libssh_pki_key_generate_rsa",
            "-Dpki_key_make_ecpoint_string=libssh_pki_key_make_ecpoint_string",
            "-Dpki_key_to_blob=libssh_pki_key_to_blob",
            "-Dpki_private_key_from_base64=libssh_pki_private_key_from_base64",
            "-Dpki_private_key_to_pem=libssh_pki_private_key_to_pem",
            "-Dpki_privatekey_type_from_string=libssh_pki_privatekey_type_from_string",
            "-Dpki_privkey_build_ecdsa=libssh_pki_privkey_build_ecdsa",
            "-Dpki_privkey_build_ed25519=libssh_pki_privkey_build_ed25519",
            "-Dpki_privkey_build_rsa=libssh_pki_privkey_build_rsa",
            "-Dpki_pubkey_build_ecdsa=libssh_pki_pubkey_build_ecdsa",
            "-Dpki_pubkey_build_ed25519=libssh_pki_pubkey_build_ed25519",
            "-Dpki_pubkey_build_rsa=libssh_pki_pubkey_build_rsa",
            "-Dpki_sign_data=libssh_pki_sign_data",
            "-Dpki_signature_from_blob=libssh_pki_signature_from_blob",
            "-Dpki_signature_from_ed25519_blob=libssh_pki_signature_from_ed25519_blob",
            "-Dpki_signature_to_blob=libssh_pki_signature_to_blob",
            "-Dpki_sk_signature_buffer_prepare=libssh_pki_sk_signature_buffer_prepare",
            "-Dpki_verify_data_signature=libssh_pki_verify_data_signature",
            "-Dproxy_disconnect=libssh_proxy_disconnect",
            "-Dpublickey_from_string=libssh_publickey_from_string",
            "-Dsecure_memcmp=libssh_secure_memcmp",
            "-Dserver_set_kex=libssh_server_set_kex",
            "-Dsha1=libssh_sha1",
            "-Dsha1_ctx_free=libssh_sha1_ctx_free",
            "-Dsha1_final=libssh_sha1_final",
            "-Dsha1_init=libssh_sha1_init",
            "-Dsha1_update=libssh_sha1_update",
            "-Dsha256=libssh_sha256",
            "-Dsha256_ctx_free=libssh_sha256_ctx_free",
            "-Dsha256_final=libssh_sha256_final",
            "-Dsha256_init=libssh_sha256_init",
            "-Dsha256_update=libssh_sha256_update",
            "-Dsha384=libssh_sha384",
            "-Dsha384_ctx_free=libssh_sha384_ctx_free",
            "-Dsha384_final=libssh_sha384_final",
            "-Dsha384_init=libssh_sha384_init",
            "-Dsha384_update=libssh_sha384_update",
            "-Dsha512=libssh_sha512",
            "-Dsha512_ctx_free=libssh_sha512_ctx_free",
            "-Dsha512_final=libssh_sha512_final",
            "-Dsha512_init=libssh_sha512_init",
            "-Dsha512_update=libssh_sha512_update",
            "-Dsntrup761_dec=libssh_sntrup761_dec",
            "-Dsntrup761_enc=libssh_sntrup761_enc",
            "-Dsntrup761_keypair=libssh_sntrup761_keypair",
            "-Dstatus_msg_free=libssh_status_msg_free",
            "-Duint64_inc=libssh_uint64_inc",
        },
        targets = { ssh = { kind = "lib" } },
        deps    = { ["compat.openssl"] = "~3.5.9", ["compat.zlib"] = "^1.3.2" },
        linux = {
            sources = {
                "*/src/threads/pthread.c",
            },
            cflags  = { "-D_GNU_SOURCE", "-pthread" },
            ldflags = { "-pthread" },
        },
        macosx = {
            sources = {
                "*/src/threads/pthread.c",
            },
        },
        windows = {
            sources = {
                "*/src/threads/winlocks.c",
            },
            cflags  = { "-D_CRT_SECURE_NO_WARNINGS", "-D_CRT_NONSTDC_NO_WARNINGS" },
            runtime = { libraries = { "iphlpapi", "ws2_32", "shell32" } },
        },
        -- mcpp does not pass c_standard to cl.exe.
        target_cfg = { ["cfg(compiler = \"msvc\")"] = { cflags = { "/std:c17" } } },
    },
}
