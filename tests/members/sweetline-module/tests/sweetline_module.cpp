// scave.sweetline C++23 module end-to-end assertion:
// verifies `import sweetline;`, syntax loading via `mcpp::dep_dir("sweetline")`,
// highlighting, incremental patch, indent guides, bracket matching,
// cross-module SyntaxCompileError catching, utilities, and exported C API.
import std;
import sweetline;
import sweetline_test_env;

int main() {
    int failures = 0;
    const auto check = [&](bool cond, std::string_view label) {
        if (!cond) {
            std::cerr << "FAILED: " << label << '\n';
            ++failures;
        }
    };

    const std::filesystem::path syn_dir(kSweetLineSyntaxesDir);
    check(kSweetLineSyntaxCount >= 112U, "syntax count >= 112");
    static_assert(sweetline::kStyleBold == 1U);
    static_assert(sweetline::kLineFlagTruncated == 1U);

    sweetline::Engine engine;
    engine.registerStyle("keyword", 1);
    engine.registerStyle("string", 2);
    engine.registerStyle("comment", 3);
    check(engine.styleName(1) == "keyword", "Engine::styleName");

    bool caught = false;
    try {
        (void)engine.compileJson("{ invalid json");
    } catch (const sweetline::SyntaxCompileError& err) {
        caught = (err.code() == sweetline::SyntaxCompileError::ERR_JSON_INVALID);
    }
    check(caught, "SyntaxCompileError across module boundary");

    auto cpp_syn = engine.compileFile((syn_dir / "cpp.json").string());
    check(cpp_syn != nullptr && cpp_syn->name() == "cpp", "compileFile cpp.json");
    auto py_syn = engine.compileFile((syn_dir / "python.json").string());
    check(py_syn != nullptr && py_syn->name() == "python", "compileFile python.json");

    auto doc = sweetline::makeSharedPtr<sweetline::Document>("main.cpp",
        "int main() {\n"
        "  const char* msg = \"hello\"; // comment\n"
        "  return 0;\n"
        "}\n");
    auto analyzer = engine.createDocumentAnalyzer(doc);
    check(analyzer != nullptr, "createDocumentAnalyzer");

    if (analyzer) {
        auto hr = analyzer->analyze(sweetline::ColumnUnit::UTF8_CODEPOINTS);
        check(hr.lines.size() == 5 && hr.spanCount() > 0, "DocumentAnalyzer::analyze");

        bool saw_kw = false, saw_str = false, saw_cmt = false;
        for (std::size_t i = 0; i < hr.lines.size(); ++i) {
            for (const sweetline::Token& tok : hr.tokensOfLine(i)) {
                if (tok.style_id == 1) saw_kw = true;
                if (tok.style_id == 2) saw_str = true;
                if (tok.style_id == 3) saw_cmt = true;
            }
        }
        check(saw_kw && saw_str && saw_cmt, "detected keyword/string/comment tokens");

        auto ig = analyzer->analyzeIndentGuides();
        check(!ig.guide_lines.empty(), "analyzeIndentGuides");

        sweetline::Range self_b{}, partner_b{};
        check(analyzer->findMatchingBracket(0, 11, self_b, partner_b, sweetline::ColumnUnit::UTF8_CODEPOINTS),
              "findMatchingBracket");
        check(partner_b.start.line == 3 && partner_b.start.column == 0, "matching '}' at (3, 0)");

        auto patched = analyzer->patchAndAnalyze(
            sweetline::Range{{2, 9}, {2, 10}}, "42", sweetline::ColumnUnit::UTF8_CODEPOINTS);
        check(patched.spanCount() > 0, "patchAndAnalyze");
    }

    check(sweetline::Utf8Util::countChars("你好world") == 7, "Utf8Util::countChars");
    check(sweetline::StrUtil::startsWith("sweetline", "sweet"), "StrUtil::startsWith");
    check(sweetline::FileUtil::isFile((syn_dir / "cpp.json").string()), "FileUtil::isFile");

    // Verify C API exported through `import sweetline;`
    sl_engine_t c_eng = sl_engine_create();
    check(c_eng != nullptr, "sl_engine_create");
    if (c_eng) {
        check(sl_engine_register_style(c_eng, "keyword", 1) == SL_OK, "sl_engine_register_style");
        sl_error_info_t err{};
        check(sl_engine_compile_file(c_eng, (syn_dir / "cpp.json").string().c_str(), false, &err) == SL_OK,
              "sl_engine_compile_file");
        const char* sample = "int x = 1;";
        sl_line_entry_t lbuf[4]{};
        sl_token_t tbuf[32]{};
        sl_highlight_out_t out{};
        out.lines = lbuf;
        out.lines_capacity = 4;
        out.tokens = tbuf;
        out.tokens_capacity = 32;
        check(sl_engine_highlight_text(c_eng, "cpp", sample, std::strlen(sample), SL_COL_UTF8_BYTES, &out) == SL_OK,
              "sl_engine_highlight_text");
        check(out.tokens_count > 0, "C API produced tokens");
        sl_engine_destroy(c_eng);
    }

    return failures == 0 ? 0 : 1;
}
