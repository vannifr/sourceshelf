#!/bin/sh
set -eu

[ "$#" -gt 0 ] || { echo "usage: verify-stamp.sh <verify command...>" >&2; exit 64; }

if [ -n "$(git status --porcelain)" ]; then
    echo "working tree has uncommitted changes: running without a stamp" >&2
    exec "$@"
fi

tree="$(git rev-parse 'HEAD^{tree}')"
dir="$(git rev-parse --absolute-git-dir)/verify-stamps"

if [ -e "$dir/$tree" ]; then
    echo "verify stamp found for tree $tree: skipped"
    exit 0
fi

"$@"
mkdir -p "$dir"
: > "$dir/$tree"
echo "verify stamp written for tree $tree"
