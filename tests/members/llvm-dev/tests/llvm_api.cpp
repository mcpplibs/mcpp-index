// llvm.dev: parse and verify LLVM IR through the kit's libLLVM, using the
// farm include dirs and link flags the package declares.
#if defined(__linux__) || defined(__APPLE__)
#include <llvm/AsmParser/Parser.h>
#include <llvm/Config/llvm-config.h>
#include <llvm/IR/BasicBlock.h>
#include <llvm/IR/Function.h>
#include <llvm/IR/Instructions.h>
#include <llvm/IR/LLVMContext.h>
#include <llvm/IR/Module.h>
#include <llvm/IR/Verifier.h>
#include <llvm/Support/SourceMgr.h>
#include <llvm/Support/raw_ostream.h>

#include <cstdio>

int main() {
    if (LLVM_VERSION_MAJOR != 23 || LLVM_VERSION_MINOR != 1) {
        std::fprintf(stderr, "unexpected LLVM version %d.%d\n",
                     LLVM_VERSION_MAJOR, LLVM_VERSION_MINOR);
        return 1;
    }
    llvm::LLVMContext context;
    llvm::SMDiagnostic error;
    const char* source = R"IR(
define i32 @square(i32 %x) {
entry:
  %r = mul i32 %x, %x
  ret i32 %r
}
)IR";
    auto module = llvm::parseAssemblyString(source, error, context);
    if (!module) {
        error.print("llvm-dev-tests", llvm::errs());
        return 2;
    }
    if (llvm::verifyModule(*module, &llvm::errs())) return 3;
    auto* function = module->getFunction("square");
    if (!function || function->arg_size() != 1 || function->getEntryBlock().size() != 2) {
        std::fprintf(stderr, "the parsed module is not the expected square()\n");
        return 4;
    }
    bool has_mul = false;
    for (llvm::BasicBlock& block : *function)
        for (llvm::Instruction& instruction : block)
            if (llvm::isa<llvm::BinaryOperator>(instruction)) has_mul = true;
    if (!has_mul) {
        std::fprintf(stderr, "the parsed function has no binary operator\n");
        return 5;
    }
    std::puts("llvm.dev: IR parse/verify ok");
    return 0;
}
#else
int main() { return 0; }
#endif
