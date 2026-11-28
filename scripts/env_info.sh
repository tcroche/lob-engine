#!/usr/bin/env bash
set -euo pipefail
echo "$ g++ --version"
g++ --version | head -n 1
echo "$ clang++ --version"
clang++ --version | head -n 1
echo "$ cmake --version"
cmake --version | head -n 1
echo "$ ninja --version"
ninja --version
