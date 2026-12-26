import std;
import huxerui.a2ui;

namespace a2ui = huxerui::a2ui;

namespace {

void Require(bool condition, std::string_view message) {
  if (!condition) {
    throw std::runtime_error(std::string(message));
  }
}

a2ui::BasicCatalogServices MakeTestServices() {
  return {
      .load_image = [](huxerui::Uri) -> huxerui::Task<std::optional<huxerui::ImageVariant>> {
        co_return std::nullopt;
      },
      .find_icon = [](std::string_view) -> std::optional<huxerui::ImageVariant> {
        return std::nullopt;
      },
      .build_audio_view = [](const a2ui::MediaRequest&) -> huxerui::View {
        return {};
      },
      .build_video_view = [](const a2ui::MediaRequest&) -> huxerui::View {
        return {};
      },
      .open_url = [](const huxerui::Uri&) -> a2ui::FunctionResult {
        return a2ui::JsonValue{};
      },
  };
}

} // namespace

int main() {
  try {
    // 1. JsonValue parsing, structural access, serialization, and error handling.
    const a2ui::JsonValue parsed = a2ui::JsonValue::Parse(
        R"({"flag":true,"count":42,"ratio":1.5,"label":"hello","items":[1,null],"empty":null})");
    Require(!parsed.IsNull(), "parsed object must not be null");
    Require(parsed.Find("flag") && parsed.Find("flag")->Boolean() == true, "flag must be true");
    Require(parsed.Find("count") && parsed.Find("count")->SignedInteger() == 42, "count must be 42");
    Require(parsed.Find("ratio") && parsed.Find("ratio")->Number() == 1.5, "ratio must be 1.5");
    Require(parsed.Find("label") && parsed.Find("label")->String() && *parsed.Find("label")->String() == "hello",
            "label must be 'hello'");
    Require(parsed.Find("items") && parsed.Find("items")->Elements() && parsed.Find("items")->Elements()->size() == 2,
            "items must have 2 elements");
    Require(parsed.Find("empty") && parsed.Find("empty")->IsNull(), "empty must be JSON null");

    const a2ui::JsonValue roundtrip = a2ui::JsonValue::Parse(parsed.ToJson());
    Require(roundtrip == parsed, "JsonValue round-trip must preserve equality");

    bool threw_bad_json = false;
    try {
      static_cast<void>(a2ui::JsonValue::Parse("{unterminated"));
    } catch (const std::invalid_argument&) {
      threw_bad_json = true;
    }
    Require(threw_bad_json, "malformed JSON must throw std::invalid_argument");

    // 2. Basic Catalog validation rejects missing callbacks and accepts complete services.
    const a2ui::CatalogBuildResult missing = a2ui::MakeBasicCatalog({});
    Require(!missing.catalog.has_value() && !missing.diagnostics.empty(),
            "MakeBasicCatalog({}) must return diagnostics when services are omitted");

    const a2ui::CatalogBuildResult basic = a2ui::MakeBasicCatalog(MakeTestServices());
    Require(basic.catalog.has_value() && basic.diagnostics.empty(),
            "MakeBasicCatalog with complete services must succeed");
    Require(!basic.catalog->Id().empty(), "Basic Catalog must have a non-empty identifier");
    Require(!basic.catalog->Definition().IsNull(), "Basic Catalog definition must not be null");

    // 3. Catalog::Create rejects invalid catalog schemas with diagnostics.
    const a2ui::CatalogBuildResult invalid_catalog = a2ui::Catalog::Create(a2ui::JsonValue::Parse("{}"), {});
    Require(!invalid_catalog.catalog.has_value() && !invalid_catalog.diagnostics.empty(),
            "Catalog::Create({}) must fail with diagnostics");

    // 4. CheckState::CanActivate enforces pending and error severity semantics.
    a2ui::CheckState checks;
    Require(checks.CanActivate(), "empty CheckState must allow activation");
    checks.results.push_back({.valid = false, .code = "WARN", .message = "note", .severity = "warning"});
    Require(checks.CanActivate(), "warning check must still allow activation");
    checks.pending = true;
    Require(!checks.CanActivate(), "pending check must block activation");
    checks.pending = false;
    checks.results.push_back({.valid = false, .code = "ERR", .message = "required", .severity = "error"});
    Require(!checks.CanActivate(), "failed error check must block activation");

    std::cout << "PASS: all huxerui.a2ui consumer checks succeeded\n";
    return 0;
  } catch (const std::exception& ex) {
    std::cerr << "FAIL: " << ex.what() << '\n';
    return 1;
  }
}
