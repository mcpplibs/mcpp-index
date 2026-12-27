-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.osqp — OSQP 1.0.0, a solver for convex quadratic programs by operator splitting (Apache-2.0), with its builtin
-- algebra and QDLDL as the direct solver (compat.qdldl, the version upstream's build fetches). The configuration is
-- upstream's default: double values, long long indices on 64-bit targets, printing, profiling (timing), the Ctrl-C
-- handler, code generation and derivatives. The copy of AMD (BSD-3-Clause) and of SuiteSparse_config that OSQP carries
-- is built with its symbols prefixed osqp_.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "osqp",
    description = "OSQP quadratic programming solver (static)",
    licenses    = { "Apache-2.0", "BSD-3-Clause" },
    repo        = "https://github.com/osqp/osqp",
    type        = "package",

    xpm = {
        linux = {
            ["1.0.0"] = {
                url    = {
                    GLOBAL = "https://github.com/osqp/osqp/archive/refs/tags/v1.0.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/osqp/releases/download/1.0.0/osqp-1.0.0.tar.gz",
                },
                sha256 = "dd6a1c2e7e921485697d5e7cdeeb043c712526c395b3700601f51d472a7d8e48",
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
        license_files        = { "*/LICENSE", "*/NOTICE", "*/algebra/_common/lin_sys/qdldl/amd/LICENSE" },
        -- include/private and the algebra directories have headers with generic names (types.h, util.h, error.h):
        -- they are for the build alone.
        include_dirs         = {
            "*/include/public",
            "mcpp_generated/include",
            "*/include/private",
            "*/algebra/_common",
            "*/algebra/builtin",
            "*/algebra/_common/lin_sys/qdldl",
            "*/algebra/_common/lin_sys/qdldl/amd/include",
        },
        private_include_dirs = {
            "*/include/private",
            "*/algebra/_common",
            "*/algebra/builtin",
            "*/algebra/_common/lin_sys/qdldl",
            "*/algebra/_common/lin_sys/qdldl/amd/include",
        },
        generated_files      = {
            ["mcpp_generated/include/osqp_configure.h"] = [==[
/* Written by compat.osqp from upstream's osqp_configure.h.in: upstream's default options. */
#ifndef OSQP_CONFIGURE_H
# define OSQP_CONFIGURE_H

#if defined(_WIN32)
#define IS_WINDOWS
#elif defined(__APPLE__)
#define IS_MAC
#else
#define IS_LINUX
#endif

#define OSQP_ALGEBRA_BUILTIN
#define OSQP_CODEGEN
#define OSQP_ENABLE_DERIVATIVES
#define OSQP_ENABLE_PRINTING
#define OSQP_ENABLE_PROFILING
#define OSQP_ENABLE_INTERRUPT

#if defined(_WIN64) || defined(__LP64__)
#define OSQP_USE_LONG
#endif

#endif
]==],
        },
        cflags               = {
            "-Damd_l_order=osqp_amd_l_order",
            "-Damd_l_defaults=osqp_amd_l_defaults",
            "-Damd_l_control=osqp_amd_l_control",
            "-Damd_l_info=osqp_amd_l_info",
            "-Damd_l_valid=osqp_amd_l_valid",
            "-Damd_l_aat=osqp_amd_l_aat",
            "-Damd_l_postorder=osqp_amd_l_postorder",
            "-Damd_l_post_tree=osqp_amd_l_post_tree",
            "-Damd_l_dump=osqp_amd_l_dump",
            "-Damd_l_debug=osqp_amd_l_debug",
            "-Damd_l_debug_init=osqp_amd_l_debug_init",
            "-Damd_l_preprocess=osqp_amd_l_preprocess",
            "-Damd_l1=osqp_amd_l1",
            "-Damd_l2=osqp_amd_l2",
            "-Damd_order=osqp_amd_order",
            "-Damd_defaults=osqp_amd_defaults",
            "-Damd_control=osqp_amd_control",
            "-Damd_info=osqp_amd_info",
            "-Damd_valid=osqp_amd_valid",
            "-Damd_aat=osqp_amd_aat",
            "-Damd_postorder=osqp_amd_postorder",
            "-Damd_post_tree=osqp_amd_post_tree",
            "-Damd_dump=osqp_amd_dump",
            "-Damd_debug=osqp_amd_debug",
            "-Damd_debug_init=osqp_amd_debug_init",
            "-Damd_preprocess=osqp_amd_preprocess",
            "-Damd_1=osqp_amd_1",
            "-Damd_2=osqp_amd_2",
            "-DSuiteSparse_config=osqp_SuiteSparse_config",
            "-DSuiteSparse_start=osqp_SuiteSparse_start",
            "-DSuiteSparse_finish=osqp_SuiteSparse_finish",
            "-DSuiteSparse_malloc=osqp_SuiteSparse_malloc",
            "-DSuiteSparse_calloc=osqp_SuiteSparse_calloc",
            "-DSuiteSparse_realloc=osqp_SuiteSparse_realloc",
            "-DSuiteSparse_free=osqp_SuiteSparse_free",
            "-DSuiteSparse_tic=osqp_SuiteSparse_tic",
            "-DSuiteSparse_toc=osqp_SuiteSparse_toc",
            "-DSuiteSparse_time=osqp_SuiteSparse_time",
            "-DSuiteSparse_hypot=osqp_SuiteSparse_hypot",
            "-DSuiteSparse_divcomplex=osqp_SuiteSparse_divcomplex",
            "-DSuiteSparse_version=osqp_SuiteSparse_version",
            -- The solver's internal functions have no prefix of their own (polish, vstack, print_header); every one
            -- is built as osqp_int_<name>. The public functions (osqp_*, OSQP*) keep their names.
            "-Dadapt_rho=osqp_int_adapt_rho",
            "-Dadjoint_derivative_compute=osqp_int_adjoint_derivative_compute",
            "-Dadjoint_derivative_get_mat=osqp_int_adjoint_derivative_get_mat",
            "-Dadjoint_derivative_get_vec=osqp_int_adjoint_derivative_get_vec",
            "-Dadjoint_derivative_linsys_solver=osqp_int_adjoint_derivative_linsys_solver",
            "-Dadjoint_derivative_qdldl=osqp_int_adjoint_derivative_qdldl",
            "-Dcheck_termination=osqp_int_check_termination",
            "-Dcodegen_defines=osqp_int_codegen_defines",
            "-Dcodegen_example=osqp_int_codegen_example",
            "-Dcodegen_inc=osqp_int_codegen_inc",
            "-Dcodegen_src=osqp_int_codegen_src",
            "-Dcompute_inf_norm_cols_KKT=osqp_int_compute_inf_norm_cols_KKT",
            "-Dcompute_obj_val_dual_gap=osqp_int_compute_obj_val_dual_gap",
            "-Dcompute_rho_estimate=osqp_int_compute_rho_estimate",
            "-Dcopy_settings=osqp_int_copy_settings",
            "-Dcsc_AtDA_extract_diag=osqp_int_csc_AtDA_extract_diag",
            "-Dcsc_Atxpy=osqp_int_csc_Atxpy",
            "-Dcsc_Axpy=osqp_int_csc_Axpy",
            "-Dcsc_Axpy_sym_triu=osqp_int_csc_Axpy_sym_triu",
            "-Dcsc_col_norm_inf=osqp_int_csc_col_norm_inf",
            "-Dcsc_copy=osqp_int_csc_copy",
            "-Dcsc_cumsum=osqp_int_csc_cumsum",
            "-Dcsc_done=osqp_int_csc_done",
            "-Dcsc_extract_diag=osqp_int_csc_extract_diag",
            "-Dcsc_is_eq=osqp_int_csc_is_eq",
            "-Dcsc_lmult_diag=osqp_int_csc_lmult_diag",
            "-Dcsc_pinv=osqp_int_csc_pinv",
            "-Dcsc_rmult_diag=osqp_int_csc_rmult_diag",
            "-Dcsc_row_norm_inf=osqp_int_csc_row_norm_inf",
            "-Dcsc_row_norm_inf_sym_triu=osqp_int_csc_row_norm_inf_sym_triu",
            "-Dcsc_scale=osqp_int_csc_scale",
            "-Dcsc_spalloc=osqp_int_csc_spalloc",
            "-Dcsc_spfree=osqp_int_csc_spfree",
            "-Dcsc_submatrix_byrows=osqp_int_csc_submatrix_byrows",
            "-Dcsc_symperm=osqp_int_csc_symperm",
            "-Dcsc_to_dns=osqp_int_csc_to_dns",
            "-Dcsc_update_values=osqp_int_csc_update_values",
            "-Dc_strcpy=osqp_int_c_strcpy",
            "-Dform_KKT=osqp_int_form_KKT",
            "-Dfree_linsys_solver_qdldl=osqp_int_free_linsys_solver_qdldl",
            "-Dhas_solution=osqp_int_has_solution",
            "-Dinit_linsys_solver_qdldl=osqp_int_init_linsys_solver_qdldl",
            "-Dis_dual_infeasible=osqp_int_is_dual_infeasible",
            "-Dis_primal_infeasible=osqp_int_is_primal_infeasible",
            "-Dlimit_scaling_scalar=osqp_int_limit_scaling_scalar",
            "-Dlimit_scaling_vector=osqp_int_limit_scaling_vector",
            "-Dname_qdldl=osqp_int_name_qdldl",
            "-Doact=osqp_int_oact",
            "-Dpolish=osqp_int_polish",
            "-Dprint_footer=osqp_int_print_footer",
            "-Dprint_header=osqp_int_print_header",
            "-Dprint_polish=osqp_int_print_polish",
            "-Dprint_setup_header=osqp_int_print_setup_header",
            "-Dprint_summary=osqp_int_print_summary",
            "-Dreset_info=osqp_int_reset_info",
            "-Dscale_data=osqp_int_scale_data",
            "-Dset_rho_vec=osqp_int_set_rho_vec",
            "-Dsolve_linsys_qdldl=osqp_int_solve_linsys_qdldl",
            "-Dstore_solution=osqp_int_store_solution",
            "-Dswap_vectors=osqp_int_swap_vectors",
            "-Dtriplet_to_csc=osqp_int_triplet_to_csc",
            "-Dtriplet_to_csr=osqp_int_triplet_to_csr",
            "-Dtriu_to_csc=osqp_int_triu_to_csc",
            "-Dunscale_data=osqp_int_unscale_data",
            "-Dunscale_lu=osqp_int_unscale_lu",
            "-Dunscale_PA=osqp_int_unscale_PA",
            "-Dunscale_solution=osqp_int_unscale_solution",
            "-Dupdate_info=osqp_int_update_info",
            "-Dupdate_KKT_A=osqp_int_update_KKT_A",
            "-Dupdate_KKT_P=osqp_int_update_KKT_P",
            "-Dupdate_KKT_param2=osqp_int_update_KKT_param2",
            "-Dupdate_linsys_solver_matrices_qdldl=osqp_int_update_linsys_solver_matrices_qdldl",
            "-Dupdate_linsys_solver_rho_vec_qdldl=osqp_int_update_linsys_solver_rho_vec_qdldl",
            "-Dupdate_rho_vec=osqp_int_update_rho_vec",
            "-Dupdate_settings_linsys_solver_qdldl=osqp_int_update_settings_linsys_solver_qdldl",
            "-Dupdate_status=osqp_int_update_status",
            "-Dupdate_x=osqp_int_update_x",
            "-Dupdate_xz_tilde=osqp_int_update_xz_tilde",
            "-Dupdate_y=osqp_int_update_y",
            "-Dupdate_z=osqp_int_update_z",
            "-Dvalidate_data=osqp_int_validate_data",
            "-Dvalidate_linsys_solver=osqp_int_validate_linsys_solver",
            "-Dvalidate_settings=osqp_int_validate_settings",
            "-Dvec_mult_scalar=osqp_int_vec_mult_scalar",
            "-Dvec_negate=osqp_int_vec_negate",
            "-Dvec_set_scalar=osqp_int_vec_set_scalar",
            "-Dvstack=osqp_int_vstack",
            "-Dwarm_start_linsys_solver_qdldl=osqp_int_warm_start_linsys_solver_qdldl",
        },
        sources              = {
            "*/src/auxil.c",
            "*/src/codegen.c",
            "*/src/derivative.c",
            "*/src/error.c",
            "*/src/osqp_api.c",
            "*/src/polish.c",
            "*/src/scaling.c",
            "*/src/util.c",
            "*/algebra/_common/csc_math.c",
            "*/algebra/_common/csc_utils.c",
            "*/algebra/_common/kkt.c",
            "*/algebra/_common/lin_sys/qdldl/qdldl_interface.c",
            "*/algebra/_common/lin_sys/qdldl/amd/src/SuiteSparse_config.c",
            "*/algebra/_common/lin_sys/qdldl/amd/src/amd_1.c",
            "*/algebra/_common/lin_sys/qdldl/amd/src/amd_2.c",
            "*/algebra/_common/lin_sys/qdldl/amd/src/amd_aat.c",
            "*/algebra/_common/lin_sys/qdldl/amd/src/amd_control.c",
            "*/algebra/_common/lin_sys/qdldl/amd/src/amd_defaults.c",
            "*/algebra/_common/lin_sys/qdldl/amd/src/amd_info.c",
            "*/algebra/_common/lin_sys/qdldl/amd/src/amd_order.c",
            "*/algebra/_common/lin_sys/qdldl/amd/src/amd_postorder.c",
            "*/algebra/_common/lin_sys/qdldl/amd/src/amd_post_tree.c",
            "*/algebra/_common/lin_sys/qdldl/amd/src/amd_preprocess.c",
            "*/algebra/_common/lin_sys/qdldl/amd/src/amd_valid.c",
            "*/algebra/builtin/algebra_libs.c",
            "*/algebra/builtin/matrix.c",
            "*/algebra/builtin/vector.c",
        },
        targets              = { osqp = { kind = "lib" } },
        deps                 = { ["compat.qdldl"] = "0.1.8" },
        linux                = {
            sources = { "*/src/interrupt_unix.c", "*/src/timing_linux.c" },
            cflags  = { "-D_GNU_SOURCE" },
            ldflags = { "-lm" },
        },
        macosx               = {
            sources = { "*/src/interrupt_unix.c", "*/src/timing_macos.c" },
            ldflags = { "-lm" },
        },
        windows              = {
            sources = { "*/src/interrupt_windows.c", "*/src/timing_windows.c" },
            cflags  = { "-D_CRT_SECURE_NO_WARNINGS" },
        },
    },
}

