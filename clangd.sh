#!/bin/bash
set -eu
cd "$(dirname "$0")"
exec ./setup.sh make
