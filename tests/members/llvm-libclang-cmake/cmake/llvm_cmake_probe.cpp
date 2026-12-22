#include "llvm_cmake_probe.hpp"

#include <clang/Basic/Version.h>
#include <llvm/Config/llvm-config.h>
#include <llvm/IR/LLVMContext.h>
#include <llvm/IR/Module.h>

#include <string>

namespace llvm_cmake_probe {

std::string describe() {
    llvm::LLVMContext context;
    llvm::Module module("cmake_probe", context);
    return std::string("LLVM ") + std::to_string(LLVM_VERSION_MAJOR) + "."
        + std::to_string(LLVM_VERSION_MINOR) + " / Clang "
        + std::to_string(CLANG_VERSION_MAJOR) + "."
        + std::to_string(CLANG_VERSION_MINOR) + " / module " + module.getName().str();
}

} // namespace llvm_cmake_probe
