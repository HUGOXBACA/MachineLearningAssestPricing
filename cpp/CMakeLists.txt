cmake_minimum_required(VERSION 3.20)
project(mlap LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

add_library(mlap_core INTERFACE)
target_include_directories(mlap_core INTERFACE include)
target_compile_features(mlap_core INTERFACE cxx_std_20)

if(MSVC)
  target_compile_options(mlap_core INTERFACE /W4 /WX)
else()
  target_compile_options(mlap_core INTERFACE -Wall -Wextra -Wpedantic -Werror)
endif()

if(EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/tests/CMakeLists.txt")
  enable_testing()
  add_subdirectory(tests)
endif()
