#!/bin/bash
set -eu
cd "$(dirname "$0")"
unset LDFLAGS
./setup.sh make
dir=build/clangd
case "${1:-make}" in
  make) ;;
  xcode) ./setup.sh xcode; dir=build/xcode ;;
  *) echo "Usage: $0 [make|xcode]" >&2; exit 2 ;;
esac
# The sample uses project() as its executable target name.
target=$(sed -n 's/^CMAKE_PROJECT_NAME:STATIC=//p' "$dir/CMakeCache.txt")
cmake --build "$dir" --config Debug --target "$target" \
  --parallel "${CMAKE_BUILD_PARALLEL_LEVEL:-8}"
