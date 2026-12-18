// A minimal Clang plugin built natively with mcpp: it registers a pragma
// handler, so an input containing `#pragma llvm_dev_check` compiles only when
// the plugin is actually loaded by the kit's clang. The build.mcpp check action
// enforces that with -Werror=unknown-pragmas.
#if defined(__linux__) || defined(__APPLE__)

#include "clang/AST/ASTConsumer.h"
#include "clang/Frontend/CompilerInstance.h"
#include "clang/Frontend/FrontendPluginRegistry.h"
#include "clang/Lex/Pragma.h"
#include "clang/Lex/Preprocessor.h"

#include <memory>
#include <string>
#include <vector>

namespace {

class LlvmDevPragmaHandler final : public clang::PragmaHandler {
public:
    LlvmDevPragmaHandler() : clang::PragmaHandler("llvm_dev_check") {}

    void HandlePragma(clang::Preprocessor &, clang::PragmaIntroducer,
                      clang::Token &) override {}
};

class LlvmDevASTConsumer final : public clang::ASTConsumer {};

class LlvmDevCheckAction final : public clang::PluginASTAction {
public:
    std::unique_ptr<clang::ASTConsumer> CreateASTConsumer(
        clang::CompilerInstance &ci, llvm::StringRef) override {
        ci.getPreprocessor().AddPragmaHandler(new LlvmDevPragmaHandler());
        return std::make_unique<LlvmDevASTConsumer>();
    }

    bool ParseArgs(const clang::CompilerInstance &,
                   const std::vector<std::string> &) override {
        return true;
    }
};

} // namespace

static clang::FrontendPluginRegistry::Add<LlvmDevCheckAction> llvm_dev_check_plugin(
    "llvm-dev-check", "accepts #pragma llvm_dev_check");

#else

extern "C" int mcpp_llvm_libclang_plugin_platform_placeholder(void) { return 0; }

#endif
