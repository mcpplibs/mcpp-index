import std;
import mcpplibs.mwrap.tinygltf;

int main() {
    constexpr std::string_view gltf = R"({
        "asset": {"version":"2.0"},
        "nodes": [{"name":"Root","translation":[1,2,3]}]
    })";
    tinygltf3::Model model;
    tinygltf3::ErrorStack errors;
    auto rc = tinygltf3::parse(model, errors, reinterpret_cast<const std::uint8_t*>(gltf.data()), gltf.size());
    if (rc != TG3_OK || errors.has_error() || model->nodes_count != 1) return 1;
    const auto& node = model->nodes[0];
    if (!tg3_str_equals_cstr(node.name, "Root") || node.translation[2] != 3) return 2;
    using namespace mcpplibs::mwrap::tinygltf::macros;
    if (tg3_num_components(TG3_TYPE_VEC3) != 3) return 3;

    // Built-in file I/O must remain opt-in for callers parsing untrusted assets.
    const auto path = std::filesystem::current_path() / "tinygltf-parse-input.gltf";
    if (!(std::ofstream(path) << gltf)) return 4;
    tinygltf3::Model from_file;
    rc = tinygltf3::parse_file(from_file, errors, path.string().c_str());
    std::filesystem::remove(path);
    return rc != TG3_OK && errors.has_error() ? 0 : 5;
}
