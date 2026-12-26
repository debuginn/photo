#!/bin/sh
# Public build provenance, generated after a successful site build.
set -eu
root=$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd)
out=${1:?usage: write-build-version.sh OUTPUT_DIRECTORY}
case "$out" in /*) ;; *) out="$root/$out";; esac
[ -d "$out" ] || { echo "Build output does not exist: $out" >&2; exit 1; }
stamp=${BUILD_VERSION_DATE:-$(date +%Y%m%d)}
case "$stamp" in [0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]) ;; *) exit 1;; esac
commit=$(git -C "$root" rev-parse HEAD)
short=$(git -C "$root" rev-parse --short=7 HEAD)
printf '{"version":"%s%s","commit":"%s"}\n' "$stamp" "$short" "$commit" > "$out/build-version.json"
