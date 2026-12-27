// llvm.libclang: build and inspect a Clang AST through the kit's libclang-cpp,
// then load the mcpp-built Clang plugin into the kit's own clang. llvm.dev is
// brought in transitively, so LLVM headers and libLLVM are present.
#if defined(__linux__) || defined(__APPLE__)
#include <clang/AST/ASTContext.h>
#include <clang/AST/Decl.h>
#include <clang/Basic/Version.h>
#include <clang/Tooling/Tooling.h>
#include <llvm/Config/llvm-config.h>

#include <dlfcn.h>
#include <unistd.h>
#if defined(__APPLE__)
#include <mach-o/dyld.h>
#endif

#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <filesystem>
#include <fstream>
#include <memory>
#include <string>

namespace {

namespace fs = std::filesystem;

std::string shell_quote(const std::string& value) {
    std::string out = "'";
    for (char c : value) {
        if (c == '\'') out += "'\\''";
        else out += c;
    }
    out += "'";
    return out;
}

// The file the loaded libclang-cpp was read from. ELF: the object holding a
// libclang-cpp function. Mach-O: the dyld image named libclang-cpp (an address
// taken in the executable can be a stub of the executable itself).
fs::path loaded_libclang_cpp() {
#if defined(__APPLE__)
    for (uint32_t i = 0, n = _dyld_image_count(); i < n; ++i) {
        const char* name = _dyld_get_image_name(i);
        if (name == nullptr) continue;
        const fs::path image(name);
        if (image.filename().generic_string().rfind("libclang-cpp", 0) == 0) return image;
    }
    return {};
#else
    Dl_info info{};
    if (dladdr(reinterpret_cast<void*>(&clang::tooling::buildASTFromCodeWithArgs), &info) == 0
        || info.dli_fname == nullptr) return {};
    return fs::path(info.dli_fname);
#endif
}

// The running executable's path (`/proc/self/exe`; `_NSGetExecutablePath`).
fs::path self_executable() {
#if defined(__APPLE__)
    uint32_t size = 0;
    _NSGetExecutablePath(nullptr, &size);
    std::string buffer(size, '\0');
    if (_NSGetExecutablePath(buffer.data(), &size) != 0) return {};
    buffer.resize(std::char_traits<char>::length(buffer.c_str()));
    std::error_code ec;
    return fs::canonical(fs::path(buffer), ec);
#else
    std::error_code ec;
    return fs::canonical("/proc/self/exe", ec);
#endif
}

// The mcpp-built plugin beside the executable: `libclang_check_plugin.so` on
// Linux, `.dylib` on macOS.
fs::path find_plugin(const fs::path& dir) {
    const std::string suffix =
#if defined(__APPLE__)
        ".dylib";
#else
        ".so";
#endif
    std::error_code ec;
    for (const auto& entry : fs::directory_iterator(dir, ec)) {
        const std::string name = entry.path().filename().generic_string();
        if (name.find("clang_check_plugin") != std::string::npos
            && name.size() > suffix.size()
            && name.compare(name.size() - suffix.size(), suffix.size(), suffix) == 0
            && entry.is_regular_file(ec)) return entry.path();
    }
    return {};
}

int check_clang_plugin_load() {
    const fs::path loaded = loaded_libclang_cpp();
    if (loaded.empty()) {
        std::fprintf(stderr, "cannot locate the loaded libclang-cpp\n");
        return 5;
    }
    const fs::path lib = fs::weakly_canonical(loaded);
    const fs::path kit_clang = lib.parent_path().parent_path() / "bin" / "clang";
    if (!fs::is_regular_file(kit_clang)) {
        std::fprintf(stderr, "the kit clang is missing beside libclang-cpp: %s\n",
                     kit_clang.generic_string().c_str());
        return 6;
    }

    const fs::path self = self_executable();
    const fs::path plugin = self.empty() ? fs::path() : find_plugin(self.parent_path());
    if (plugin.empty() || !fs::is_regular_file(plugin)) {
        std::fprintf(stderr, "the mcpp-built clang plugin is missing beside %s\n",
                     self.generic_string().c_str());
        return 7;
    }

    const fs::path input = fs::temp_directory_path()
        / ("mcpp_llvm_libclang_pragma_" + std::to_string(static_cast<long>(getpid())) + ".cpp");
    {
        std::ofstream out(input);
        out << "#pragma llvm_dev_check\nint mcpp_plugin_probe() { return 0; }\n";
    }
    if (!fs::is_regular_file(input)) {
        std::fprintf(stderr, "cannot write the plugin probe input %s\n",
                     input.generic_string().c_str());
        return 8;
    }

    const std::string command = shell_quote(kit_clang.generic_string())
        + " --target=" LLVM_HOST_TRIPLE " -fsyntax-only -Werror=unknown-pragmas"
          " -Xclang -load -Xclang " + shell_quote(plugin.generic_string())
        + " -Xclang -plugin -Xclang llvm-dev-check "
        + shell_quote(input.generic_string());
    const int status = std::system(command.c_str());
    std::error_code ec;
    fs::remove(input, ec);
    if (status != 0) {
        std::fprintf(stderr, "the kit clang did not load the mcpp-built plugin (status %d)\n", status);
        return 9;
    }
    return 0;
}

} // namespace

int main() {
    if (CLANG_VERSION_MAJOR != 23 || CLANG_VERSION_MINOR != 1) {
        std::fprintf(stderr, "unexpected Clang version %d.%d\n",
                     CLANG_VERSION_MAJOR, CLANG_VERSION_MINOR);
        return 1;
    }
    if (LLVM_VERSION_MAJOR != 23 || LLVM_VERSION_MINOR != 1) {
        std::fprintf(stderr, "llvm.dev did not provide LLVM 23.1 transitively\n");
        return 2;
    }
    // The target is named: the macOS kit of 23.1.3 was configured with an empty
    // LLVM_DEFAULT_TARGET_TRIPLE (llvm/Config/llvm-config.h), so a tool that
    // names none sees `unknown target triple 'unknown'`. LLVM_HOST_TRIPLE is the
    // triple the kit was built for.
    std::unique_ptr<clang::ASTUnit> ast =
        clang::tooling::buildASTFromCodeWithArgs(
            "int square(int x) { return x * x; }", {"--target=" LLVM_HOST_TRIPLE});
    if (!ast) {
        std::fprintf(stderr, "Clang tooling did not build an AST\n");
        return 3;
    }
    bool found = false;
    clang::TranslationUnitDecl* unit = ast->getASTContext().getTranslationUnitDecl();
    for (clang::Decl* decl : unit->decls()) {
        if (auto* function = llvm::dyn_cast<clang::FunctionDecl>(decl)) {
            if (function->getNameAsString() == "square") found = true;
        }
    }
    if (!found) {
        std::fprintf(stderr, "the AST has no square() function declaration\n");
        return 4;
    }
    if (const int rc = check_clang_plugin_load(); rc != 0) return rc;
    std::puts("llvm.libclang: Clang AST/tooling and plugin load ok");
    return 0;
}
#else
int main() { return 0; }
#endif
