// Verify traditional #include header consumption and private include isolation.
#if __has_include("internal_syntax.h")
#error "Private header internal_syntax.h must not leak to consumers!"
#endif

#include <cstring>
#include <filesystem>
#include <iostream>
#include "sweetline/sweetline.h"
#include "sweetline/c_sweetline.h"
#include "sweetline_test_env.h"

int main() {
    int failures = 0;
    const auto check = [&](bool cond, const char* label) {
        if (!cond) {
            std::cerr << "FAILED: " << label << '\n';
            ++failures;
        }
    };

    static_assert(SL_STYLE_BOLD == 1U);
    static_assert(SL_LINE_FLAG_TRUNCATED == 1U);

    const std::filesystem::path syn_dir(SWEETLINE_SYNTAXES_DIR);
    sweetline::Engine engine;
    engine.registerStyle("keyword", 1);
    auto rust_syn = engine.compileFile((syn_dir / "rust.json").string());
    check(rust_syn != nullptr && rust_syn->name() == "rust", "compileFile rust.json");

    auto hr = engine.highlightText("main.rs", "fn main() { let x = 1; }");
    check(hr.spanCount() > 0, "header highlightText");

    sl_engine_t c_eng = sl_engine_create();
    check(c_eng != nullptr, "header sl_engine_create");
    if (c_eng) {
        sl_error_info_t err{};
        check(sl_engine_compile_file(c_eng, (syn_dir / "rust.json").string().c_str(), false, &err) == SL_OK,
              "header sl_engine_compile_file");
        sl_engine_destroy(c_eng);
    }

    return failures == 0 ? 0 : 1;
}
