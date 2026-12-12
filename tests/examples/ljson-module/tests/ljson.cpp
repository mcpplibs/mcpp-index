// skl.ljson Form A assertions: the C++ API, its re-exported C interface,
// ParseError kinds and the jnum helpers, with no header included.
import std.compat;
import skl.ljson;

using namespace skl::ljson;

int main() {
    auto document = Document::parse(R"({"name":"LJSON","ids":[1,2,3],"mask":0xCAFE})");
    if (!document) return 1;

    Value root = document->root();
    if (root["name"].as_string() != "LJSON") return 2;
    if (root["ids"].size() != 3 || root["ids"][2].as_int() != 3) return 3;
    if (root["mask"].as_uint() != 0xCAFE) return 4;

    // The C interface is re-exported and uses global upstream names.
    char text[] = R"({"x":7})";
    json_object *raw = json_parse_str(text, strlen(text));
    if (raw == nullptr) return 5;
    if (json_get_int_value(json_get_object_item(raw, "x", nullptr)) != 7) return 6;
    json_del_object(raw);

    auto invalid = Document::parse(R"({"unterminated": )");
    if (invalid || invalid.error().kind() != ParseErrorKind::InvalidJson) return 7;

    auto missing = Document::parse_file("skl-ljson-file-that-does-not-exist.json");
    if (missing || missing.error().kind() != ParseErrorKind::IoError) return 8;

    auto printed = document->to_string(false);
    if (!printed || printed->find("\"name\":\"LJSON\"") == std::string::npos) return 9;

    if (format_double(9.9) != "9.9") return 10;
    if (format_hex(0xCAFEu) != "0xcafe") return 11;
    if (JSON_VERSION != 0x050006) return 12;
    if (JSON_SAX_APIS_SUPPORT != 1) return 13;

    return 0;
}
