// llvm.libclang: build and inspect a Clang AST through the kit's libclang-cpp,
// then load the mcpp-built Clang plugin into the kit's own clang. llvm.dev is
// brought in transitively, so LLVM headers and libLLVM are present.
#if defined(__linux__)
#include <clang/AST/ASTContext.h>
#include <clang/AST/Decl.h>
#include <clang/Basic/Version.h>
#include <clang/Tooling/Tooling.h>
#include <llvm/Config/llvm-config.h>

#include <dlfcn.h>
#include <unistd.h>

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

int check_clang_plugin_load() {
    Dl_info info{};
    if (dladdr(reinterpret_cast<void*>(&clang::tooling::buildASTFromCodeWithArgs), &info) == 0
        || info.dli_fname == nullptr) {
        std::fprintf(stderr, "cannot locate the loaded libclang-cpp\n");
        return 5;
    }
    const fs::path lib = fs::weakly_canonical(fs::path(info.dli_fname));
    const fs::path kit_clang = lib.parent_path().parent_path() / "bin" / "clang";
    if (!fs::is_regular_file(kit_clang)) {
        std::fprintf(stderr, "the kit clang is missing beside libclang-cpp: %s\n",
                     kit_clang.generic_string().c_str());
        return 6;
    }

    std::error_code ec;
    const fs::path self = fs::canonical("/proc/self/exe", ec);
    const fs::path plugin = self.parent_path() / "libclang_check_plugin.so";
    if (ec || !fs::is_regular_file(plugin)) {
        std::fprintf(stderr, "the mcpp-built clang plugin is missing: %s\n",
                     plugin.generic_string().c_str());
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
        + " -fsyntax-only -Werror=unknown-pragmas"
          " -Xclang -load -Xclang " + shell_quote(plugin.generic_string())
        + " -Xclang -plugin -Xclang llvm-dev-check "
        + shell_quote(input.generic_string());
    const int status = std::system(command.c_str());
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
    std::unique_ptr<clang::ASTUnit> ast =
        clang::tooling::buildASTFromCode("int square(int x) { return x * x; }");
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
