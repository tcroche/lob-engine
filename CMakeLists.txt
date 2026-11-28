cmake_minimum_required(VERSION 3.25)
project(lob_engine LANGUAGES CXX)

set(CMAKE_CXX_EXTENSIONS OFF)

add_library(lob_warnings INTERFACE)
target_compile_options(lob_warnings INTERFACE
        -Wall
        -Wextra
        -Wpedantic
        -Wconversion
        -Wsign-conversion
        -Werror
)

add_executable(lob_engine src/main.cpp)
target_compile_features(lob_engine PUBLIC cxx_std_20)
target_link_libraries(lob_engine PRIVATE lob_warnings)
