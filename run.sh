#!/usr/bin/env bash
set -euo pipefail
archive=${1:?rootfs archive}
expected=${2:?sha256 digest}
tag=${3:?local image tag}
[[ $expected =~ ^[a-f0-9]{64}$ ]]
printf '%s  %s\n' "$expected" "$archive" | sha256sum --check --status
case "$archive" in
  *.zst) expand=(zstd -dc);;
  *.gz) expand=(gzip -dc);;
  *.tar) expand=(cat);;
  *) exit 2;;
esac
id=$("${expand[@]}" -- "$archive" | docker import --change 'CMD ["/bin/sh"]' -)
docker run --rm --network none "$id" /bin/sh -ec 'echo docker-rootfs-ok'
docker tag "$id" "$tag"
docker image inspect --format '{{.Id}} {{.Architecture}}' "$tag"
