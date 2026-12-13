#!/bin/bash
set -eu
cd "$(dirname "$0")"
# Keep Homebrew LLVM linker flags out of AppleClang's compiler checks.
unset LDFLAGS

case "${1:-make}" in
  make)
    cmake -S . -B build/clangd -G "Unix Makefiles" \
      -DCMAKE_BUILD_TYPE=Debug -DCMAKE_EXPORT_COMPILE_COMMANDS=ON
    ;;
  xcode)
    cmake -S . -B build/xcode -G Xcode
    ;;
  *) echo "Usage: $0 [make|xcode]" >&2; exit 2 ;;
esac
