#!/bin/sh
set -eu

cd "$(dirname "$0")/docs"
exec python3 -m http.server "${1:-4244}" --bind 127.0.0.1
