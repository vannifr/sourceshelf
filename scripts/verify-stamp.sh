#!/bin/sh
set -eu

[ "$#" -gt 0 ] || { echo "usage: verify-stamp.sh <verify command...>" >&2; exit 64; }

if [ -z "${VERIFY_STAMP_ASSUME_CLEAN:-}" ] && [ -n "$(git status --porcelain)" ]; then
    echo "working tree has uncommitted changes: running without a stamp" >&2
    exec "$@"
fi

tree="$(git rev-parse 'HEAD^{tree}')"
dir="${VERIFY_STAMP_DIR:-$(git rev-parse --absolute-git-dir)/verify-stamps}"
ttl_minutes="${VERIFY_STAMP_TTL_MIN:-240}"

if [ -e "$dir/$tree" ] && [ -z "$(find "$dir/$tree" -mmin "+$ttl_minutes" 2>/dev/null)" ]; then
    echo "verify stamp found for tree $tree: skipped"
    exit 0
fi

"$@"
mkdir -p "$dir"
: > "$dir/$tree"
echo "verify stamp written for tree $tree"
