-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.implot: ImPlot, the plotting extension of Dear ImGui, built from the upstream release over compat.imgui, so a
-- program holds one Dear ImGui. implot.cpp and implot_items.cpp are the library. implot_demo.cpp (ImPlot::ShowDemoWindow)
-- is left out: it calls Dear ImGui's own demo window, which compat.imgui does not build (imgui_demo.cpp).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "implot",
    description = "ImPlot: immediate-mode plotting for Dear ImGui",
    licenses    = {"MIT"},
    repo        = "https://github.com/epezent/implot",
    type        = "package",

    xpm = {
        linux = {
            ["1.1"] = {
                url    = "https://github.com/epezent/implot/archive/refs/tags/v1.1.tar.gz",
                sha256 = "f13e1e111db2df1687e1568644429c2184eb5115867dc76bb0a8bd17a2e72ae8",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        -- The package's root holds its two headers (implot.h, implot_internal.h), both installed by upstream's packagers.
        include_dirs = {"*"},
        sources = {
            "*/implot.cpp",
            "*/implot_items.cpp",
        },
        targets = { ["implot"] = { kind = "lib" } },
        -- The docking release of Dear ImGui, which the collection's imgui feature pins. A bare version, not a range:
        -- "^1.92.8-docking" alone resolves to 1.93.0, which has no docking sources.
        deps    = { ["compat.imgui"] = "1.92.8-docking" },
    },
}
