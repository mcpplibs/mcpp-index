-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.imguizmo: ImGuizmo (3D transform gizmos for Dear ImGui) and the widgets that ship with it, built over
-- compat.imgui, so a program holds one Dear ImGui. The sources are the ones of upstream's CMakeLists.txt, and src/ is
-- the include directory it installs (ImLightRig.h and ImZoomSlider.h are headers alone). The tag's archive, not the
-- release asset: the asset lays the same sources flat, without the README.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "imguizmo",
    description = "ImGuizmo: 3D transform gizmos, sequencer, curve, gradient, node graph and vector editors for Dear ImGui",
    licenses    = {"MIT"},
    repo        = "https://github.com/CedricGuillemet/ImGuizmo",
    type        = "package",

    xpm = {
        linux = {
            ["1.10"] = {
                url    = "https://github.com/CedricGuillemet/ImGuizmo/archive/refs/tags/1.10.tar.gz",
                sha256 = "a467155ee60a262430478a06c6534ab56fe62b053b896308581f5aa7057f5094",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        include_dirs = {"*/src"},
        sources = {
            "*/src/GraphEditor.cpp",
            "*/src/ImCurveEdit.cpp",
            "*/src/ImGradient.cpp",
            "*/src/ImGuizmo.cpp",
            "*/src/ImSequencer.cpp",
            "*/src/ImVectorEditor.cpp",
        },
        targets = { ["imguizmo"] = { kind = "lib" } },
        -- The docking release of Dear ImGui, which the collection's imgui feature pins (a bare version: see compat.implot).
        deps    = { ["compat.imgui"] = "1.92.8-docking" },
    },
}
