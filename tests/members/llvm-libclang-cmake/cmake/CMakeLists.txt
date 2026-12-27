cmake_minimum_required(VERSION 3.20)
project(llvm_cmake_probe LANGUAGES CXX)

find_package(LLVM 23.1 CONFIG REQUIRED)
find_package(Clang CONFIG REQUIRED)

if(NOT LLVM_PACKAGE_VERSION MATCHES "^23\\.1\\.3")
    message(FATAL_ERROR "unexpected LLVM_PACKAGE_VERSION '${LLVM_PACKAGE_VERSION}'")
endif()
if(NOT TARGET LLVM)
    message(FATAL_ERROR "LLVM shared target is not exported")
endif()
if(NOT TARGET clang-cpp)
    message(FATAL_ERROR "clang-cpp target is not exported")
endif()
if(NOT "X86" IN_LIST LLVM_TARGETS_TO_BUILD OR NOT "AMDGPU" IN_LIST LLVM_TARGETS_TO_BUILD OR NOT "SPIRV" IN_LIST LLVM_TARGETS_TO_BUILD)
    message(FATAL_ERROR "unexpected LLVM_TARGETS_TO_BUILD '${LLVM_TARGETS_TO_BUILD}'")
endif()

add_library(llvm_cmake_probe STATIC llvm_cmake_probe.cpp)
target_include_directories(llvm_cmake_probe PUBLIC
    "${CMAKE_CURRENT_SOURCE_DIR}/include"
    ${LLVM_INCLUDE_DIRS}
    ${CLANG_INCLUDE_DIRS})
target_link_libraries(llvm_cmake_probe PUBLIC LLVM clang-cpp)

install(TARGETS llvm_cmake_probe ARCHIVE DESTINATION lib)
install(FILES include/llvm_cmake_probe.hpp DESTINATION include)
