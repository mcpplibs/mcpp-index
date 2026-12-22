#include <libssh2.h>

#include <cstdio>
#include <cstring>

int main() {
    const char* ver = libssh2_version(LIBSSH2_VERSION_NUM);
    if (!ver || std::strcmp(ver, LIBSSH2_VERSION) != 0) {
        std::fprintf(stderr, "version mismatch: %s vs %s\n", ver ? ver : "(null)", LIBSSH2_VERSION);
        return 1;
    }

    if (libssh2_init(0) != 0) {
        std::fprintf(stderr, "libssh2_init failed\n");
        return 2;
    }

    LIBSSH2_SESSION* session = libssh2_session_init();
    if (!session) {
        std::fprintf(stderr, "libssh2_session_init failed\n");
        libssh2_exit();
        return 3;
    }

    if (libssh2_session_flag(session, LIBSSH2_FLAG_COMPRESS, 1) != 0) {
        std::fprintf(stderr, "libssh2_session_flag(COMPRESS) failed\n");
        libssh2_session_free(session);
        libssh2_exit();
        return 3;
    }

    const char** kex_algs = nullptr;
    const char** crypt_algs = nullptr;
    const char** mac_algs = nullptr;
    const char** comp_algs = nullptr;
    int n_kex = libssh2_session_supported_algs(session, LIBSSH2_METHOD_KEX, &kex_algs);
    int n_crypt = libssh2_session_supported_algs(session, LIBSSH2_METHOD_CRYPT_CS, &crypt_algs);
    int n_mac = libssh2_session_supported_algs(session, LIBSSH2_METHOD_MAC_CS, &mac_algs);
    int n_comp = libssh2_session_supported_algs(session, LIBSSH2_METHOD_COMP_CS, &comp_algs);

    bool has_zlib = false;
    for (int i = 0; i < n_comp; ++i) {
        if (std::strcmp(comp_algs[i], "zlib") == 0 ||
            std::strcmp(comp_algs[i], "zlib@openssh.com") == 0) {
            has_zlib = true;
        }
    }

    bool ok = (n_kex > 0 && n_crypt > 0 && n_mac > 0 && has_zlib);
    if (!ok) {
        std::fprintf(stderr, "algs: kex=%d crypt=%d mac=%d comp=%d has_zlib=%d\n",
                     n_kex, n_crypt, n_mac, n_comp, has_zlib);
    }
    if (kex_algs) libssh2_free(session, kex_algs);
    if (crypt_algs) libssh2_free(session, crypt_algs);
    if (mac_algs) libssh2_free(session, mac_algs);
    if (comp_algs) libssh2_free(session, comp_algs);

    LIBSSH2_KNOWNHOSTS* nh = libssh2_knownhost_init(session);
    if (!nh) { std::fprintf(stderr, "knownhost_init failed\n"); ok = false; }
    else libssh2_knownhost_free(nh);

    int br = libssh2_session_banner_set(session, "SSH-2.0-libssh2_mcpp_test");
    if (br != 0) {
        std::fprintf(stderr, "banner_set failed: %d\n", br);
        ok = false;
    }

    libssh2_session_free(session);
    libssh2_exit();
    return ok ? 0 : 4;
}
