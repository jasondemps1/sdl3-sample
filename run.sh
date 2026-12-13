#!/bin/bash
set -eu
cd "$(dirname "$0")"
case "${1:-make}" in
  make) dir=build/clangd ;;
  xcode) dir=build/xcode ;;
  *) echo "Usage: $0 [make|xcode]" >&2; exit 2 ;;
esac
cache="$dir/CMakeCache.txt"
if [[ -f "$cache" ]]; then
  name=$(sed -n 's/^CMAKE_PROJECT_NAME:STATIC=//p' "$cache")
  app="$dir/Debug/$name.app/Contents/MacOS/$name"
  if [[ -x "$app" ]]; then
    exec "$app"
  fi
fi
echo "Run ./build.sh ${1:-make} first." >&2
exit 1
