#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
output="${1:-${root}/dist}"
deb="${output}/screen_5.0.4-1~jammy1_amd64.deb"

mkdir -p "${output}"

docker build \
  --platform linux/amd64 \
  --target package \
  --output "type=local,dest=${output}" \
  "${root}"

test -f "${deb}"
ls -l "${deb}"
sha256sum "${deb}"
