#!/usr/bin/env bash
set -euo pipefail
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
mkdir -p "$dir/root/bin"
cp /bin/busybox "$dir/root/bin/"
ln -s busybox "$dir/root/bin/sh"
tar -C "$dir/root" -czf "$dir/fs.tar.gz" .
hash=$(sha256sum "$dir/fs.tar.gz" | cut -d' ' -f1)
./run.sh "$dir/fs.tar.gz" "$hash" lfs-ci:fixture
test "$(docker run --rm lfs-ci:fixture /bin/sh -c 'printf works')" = works
if ./run.sh "$dir/fs.tar.gz" "${hash//?/0}" lfs-ci:invalid; then exit 1; fi
