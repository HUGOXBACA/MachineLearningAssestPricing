#!/usr/bin/env bash
set -euo pipefail

# Run from the root of the MLAP repository.
mkdir -p .github/workflows \
         cpp/include/mlap \
         cpp/src \
         cpp/tests \
         python/mlap \
         python/tests \
         scripts

cat <<'EOF' > python/mlap/__init__.py
"""Core package for Machine Learning for Asset Pricing and Management."""

__all__: list[str] = ["__version__"]
__version__: str = "0.1.0"
EOF

cat <<'EOF' > python/tests/test_smoke.py
"""Smoke tests for the mlap package."""

import mlap


def test_package_version() -> None:
    """Verify package version string is defined."""
    assert isinstance(mlap.__version__, str)
    assert mlap.__version__
EOF

cat <<'EOF' > cpp/CMakeLists.txt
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
EOF

cat <<'EOF' > cpp/include/mlap/version.hpp
#ifndef MLAP_VERSION_HPP_
#define MLAP_VERSION_HPP_

namespace mlap {

inline constexpr const char* kVersion = "0.1.0";

}  // namespace mlap

#endif  // MLAP_VERSION_HPP_
EOF

cat <<'EOF' > cpp/tests/CMakeLists.txt
add_executable(test_version test_version.cpp)
target_link_libraries(test_version PRIVATE mlap_core)
add_test(NAME mlap.version COMMAND test_version)
EOF

cat <<'EOF' > cpp/tests/test_version.cpp
#include <cstring>

#include "mlap/version.hpp"

int main() {
  return (std::strlen(mlap::kVersion) > 0) ? 0 : 1;
}
EOF

touch .github/workflows/.gitkeep \
      cpp/src/.gitkeep \
      scripts/.gitkeep

echo "MLAP directory structure and starter files created."

