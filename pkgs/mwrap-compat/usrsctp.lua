-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- usrsctp, the userland SCTP stack (the data channels of WebRTC), built from the source list of upstream's
-- CMakeLists.txt as the static library, with the options of its meson.build: IPv4 and IPv6, without the debug output
-- and the invariant checks. Consumers see <usrsctp.h> alone.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "usrsctp",
    description = "usrsctp: SCTP (RFC 4960) as a userland library, over UDP, raw IP or a callback",
    licenses    = { "BSD-3-Clause" },
    repo        = "https://github.com/sctplab/usrsctp",
    type        = "package",

    xpm = {
        linux = {
            ["0.9.5.0"] = {
                url = {
                    GLOBAL = "https://github.com/sctplab/usrsctp/archive/refs/tags/0.9.5.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/usrsctp/releases/download/0.9.5.0/usrsctp-0.9.5.0.tar.gz",
                },
                sha256 = "260107caf318650a57a8caa593550e39bca6943e93f970c80d6c17e59d62cd92",
                -- 1: added CN mirror (gitcode mcpp-res-1); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "gnu11",
        license_files = { "*/LICENSE.md" },
        generated_files = {
            ["mcpp_generated/public/usrsctp.h"] =
[[
/* <usrsctp.h> as upstream installs it. */
#include "../../usrsctp-0.9.5.0/usrsctplib/usrsctp.h"
]],
        },
        include_dirs = {
            "mcpp_generated/public",
            "*/usrsctplib",
            "*/usrsctplib/netinet",
            "*/usrsctplib/netinet6",
        },
        private_include_dirs = {
            "*/usrsctplib",
            "*/usrsctplib/netinet",
            "*/usrsctplib/netinet6",
        },
        sources = {
            "*/usrsctplib/netinet/sctp_asconf.c",
            "*/usrsctplib/netinet/sctp_auth.c",
            "*/usrsctplib/netinet/sctp_bsd_addr.c",
            "*/usrsctplib/netinet/sctp_callout.c",
            "*/usrsctplib/netinet/sctp_cc_functions.c",
            "*/usrsctplib/netinet/sctp_crc32.c",
            "*/usrsctplib/netinet/sctp_indata.c",
            "*/usrsctplib/netinet/sctp_input.c",
            "*/usrsctplib/netinet/sctp_output.c",
            "*/usrsctplib/netinet/sctp_pcb.c",
            "*/usrsctplib/netinet/sctp_peeloff.c",
            "*/usrsctplib/netinet/sctp_sha1.c",
            "*/usrsctplib/netinet/sctp_ss_functions.c",
            "*/usrsctplib/netinet/sctp_sysctl.c",
            "*/usrsctplib/netinet/sctp_timer.c",
            "*/usrsctplib/netinet/sctp_userspace.c",
            "*/usrsctplib/netinet/sctp_usrreq.c",
            "*/usrsctplib/netinet/sctputil.c",
            "*/usrsctplib/netinet6/sctp6_usrreq.c",
            "*/usrsctplib/user_environment.c",
            "*/usrsctplib/user_mbuf.c",
            "*/usrsctplib/user_recv_thread.c",
            "*/usrsctplib/user_socket.c",
        },
        cflags = {
            "-D__Userspace__",
            "-DSCTP_SIMPLE_ALLOCATOR",
            "-DSCTP_PROCESS_LEVEL_LOCKS",
            "-DINET",
            "-DINET6",
            -- The stack keeps the names of the BSD kernel it comes from (mbufs, socket layer): they are renamed, so that a
            -- static program does not meet them elsewhere.
            "-Daccept_cond=usrsctp_k_accept_cond", "-Daccept_mtx=usrsctp_k_accept_mtx", "-Datomic_mtx=usrsctp_k_atomic_mtx",
            "-Dcalculate_crc32c=usrsctp_k_calculate_crc32c", "-Dclust_mb_args=usrsctp_k_clust_mb_args",
            "-Dcopyiniov=usrsctp_k_copyiniov", "-Dfinish_random=usrsctp_k_finish_random", "-Dgetsockaddr=usrsctp_k_getsockaddr",
            "-Dhz=usrsctp_k_hz", "-Din6_sin_2_v4mapsin6=usrsctp_k_in6_sin_2_v4mapsin6", "-Din6_sin6_2_sin=usrsctp_k_in6_sin6_2_sin",
            "-Din6_sin6_2_sin_in_sock=usrsctp_k_in6_sin6_2_sin_in_sock", "-Dinit_random=usrsctp_k_init_random",
            "-Dip6_v6only=usrsctp_k_ip6_v6only", "-Dip_defttl=usrsctp_k_ip_defttl", "-Dip_id=usrsctp_k_ip_id",
            "-Dipport_firstauto=usrsctp_k_ipport_firstauto", "-Dipport_lastauto=usrsctp_k_ipport_lastauto",
            "-Dm_adj=usrsctp_k_m_adj", "-Dmax_linkhdr=usrsctp_k_max_linkhdr", "-Dmax_protohdr=usrsctp_k_max_protohdr",
            "-Dmaxsockets=usrsctp_k_maxsockets", "-Dmb_free_ext=usrsctp_k_mb_free_ext", "-Dmbuf_initialize=usrsctp_k_mbuf_initialize",
            "-Dm_cat=usrsctp_k_m_cat", "-Dm_clget=usrsctp_k_m_clget", "-Dm_copyback=usrsctp_k_m_copyback",
            "-Dm_copydata=usrsctp_k_m_copydata", "-Dm_copym=usrsctp_k_m_copym", "-Dm_dup_pkthdr=usrsctp_k_m_dup_pkthdr",
            "-Dm_free=usrsctp_k_m_free", "-Dm_freem=usrsctp_k_m_freem", "-Dm_get=usrsctp_k_m_get", "-Dm_gethdr=usrsctp_k_m_gethdr",
            "-Dm_getm2=usrsctp_k_m_getm2", "-Dm_last=usrsctp_k_m_last", "-Dm_length=usrsctp_k_m_length",
            "-Dm_move_pkthdr=usrsctp_k_m_move_pkthdr", "-DM_PCB=usrsctp_k_M_PCB", "-Dm_prepend=usrsctp_k_m_prepend",
            "-Dm_pulldown=usrsctp_k_m_pulldown", "-Dm_pullup=usrsctp_k_m_pullup", "-DM_SONAME=usrsctp_k_M_SONAME",
            "-Dm_split=usrsctp_k_m_split", "-Dm_tag_alloc=usrsctp_k_m_tag_alloc", "-Dm_tag_copy=usrsctp_k_m_tag_copy",
            "-Dm_tag_copy_chain=usrsctp_k_m_tag_copy_chain", "-Dm_tag_delete=usrsctp_k_m_tag_delete", "-Dm_tag_delete_chain=usrsctp_k_m_tag_delete_chain",
            "-Dm_tag_free_default=usrsctp_k_m_tag_free_default", "-Dm_uiotombuf=usrsctp_k_m_uiotombuf",
            "-Dnmbclusters=usrsctp_k_nmbclusters", "-Dpack_send_buffer=usrsctp_k_pack_send_buffer", "-Dread_random=usrsctp_k_read_random",
            "-Drecv_thread_destroy=usrsctp_k_recv_thread_destroy", "-Drecv_thread_init=usrsctp_k_recv_thread_init",
            "-Dregister_recv_cb=usrsctp_k_register_recv_cb", "-Dregister_send_cb=usrsctp_k_register_send_cb",
            "-Dregister_ulp_info=usrsctp_k_register_ulp_info", "-Dretrieve_ulp_info=usrsctp_k_retrieve_ulp_info",
            "-Drto_logging=usrsctp_k_rto_logging", "-Dsack_array=usrsctp_k_sack_array", "-Dsb_max=usrsctp_k_sb_max",
            "-Dsb_max_adj=usrsctp_k_sb_max_adj", "-Dsbreserve_locked=usrsctp_k_sbreserve_locked", "-Dsbwait=usrsctp_k_sbwait",
            "-Dsend_forward_tsn=usrsctp_k_send_forward_tsn", "-Dsoabort=usrsctp_k_soabort", "-Dsoaccept=usrsctp_k_soaccept",
            "-Dsobind=usrsctp_k_sobind", "-Dsocantrcvmore=usrsctp_k_socantrcvmore", "-Dsocantrcvmore_locked=usrsctp_k_socantrcvmore_locked",
            "-Dsocantsendmore=usrsctp_k_socantsendmore", "-Dsocantsendmore_locked=usrsctp_k_socantsendmore_locked",
            "-Dsoconnect=usrsctp_k_soconnect", "-Dsocreate=usrsctp_k_socreate", "-Dsodisconnect=usrsctp_k_sodisconnect",
            "-Dsofree=usrsctp_k_sofree", "-Dsoisconnected=usrsctp_k_soisconnected", "-Dsoisconnecting=usrsctp_k_soisconnecting",
            "-Dsoisdisconnecting=usrsctp_k_soisdisconnecting", "-Dsolisten=usrsctp_k_solisten", "-Dsolisten_proto=usrsctp_k_solisten_proto",
            "-Dsolisten_proto_check=usrsctp_k_solisten_proto_check", "-Dsonewconn=usrsctp_k_sonewconn",
            "-Dsoreserve=usrsctp_k_soreserve", "-Dsowakeup=usrsctp_k_sowakeup", "-Dtimingsafe_bcmp=usrsctp_k_timingsafe_bcmp",
            "-Duiomove=usrsctp_k_uiomove", "-Dwakeup=usrsctp_k_wakeup", "-Dwakeup_one=usrsctp_k_wakeup_one",
            "-Dzone_clust=usrsctp_k_zone_clust", "-Dzone_ext_refcnt=usrsctp_k_zone_ext_refcnt", "-Dzone_mbuf=usrsctp_k_zone_mbuf",
        },
        targets = { usrsctp = { kind = "lib" } },
        deps    = {},
        linux = {
            cflags = {
                "-D_GNU_SOURCE",
                "-DHAVE_SYS_QUEUE_H",
                "-DHAVE_LINUX_IF_ADDR_H",
                "-DHAVE_LINUX_RTNETLINK_H",
                "-DHAVE_NETINET_IP_ICMP_H",
                "-DHAVE_STDATOMIC_H",
                "-pthread",
            },
            ldflags = { "-pthread" },
        },
        macosx = {
            cflags = {
                "-D__APPLE_USE_RFC_2292",
                "-DHAVE_SYS_QUEUE_H",
                "-DHAVE_SA_LEN",
                "-DHAVE_SIN_LEN",
                "-DHAVE_SIN6_LEN",
                "-DHAVE_SCONN_LEN",
                "-DHAVE_NETINET_IP_ICMP_H",
                "-DHAVE_STDATOMIC_H",
                "-Wno-address-of-packed-member",
                "-Wno-deprecated-declarations",
            },
        },
        windows = {
            cflags = { "-D_CRT_SECURE_NO_WARNINGS", "-D_WINSOCK_DEPRECATED_NO_WARNINGS" },
            runtime = { libraries = { "ws2_32", "iphlpapi", "advapi32" } },
        },
    },
}
