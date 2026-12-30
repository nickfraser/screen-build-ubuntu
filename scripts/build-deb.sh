#!/usr/bin/env bash
set -euo pipefail

version="5.0.4"
deb_version="5.0.4-1~jammy1"
source_sha256="8abd465f20e7f5e0eb506557bfdb8f9dea411667a34403aad20b6391c718aa21"
source_url="https://ftpmirror.gnu.org/gnu/screen/screen-${version}.tar.gz"
fallback_url="https://ftp.gnu.org/gnu/screen/screen-${version}.tar.gz"
workdir="/tmp/screen-build"
outdir="/out"

rm -rf "${workdir}"
mkdir -p "${workdir}" "${outdir}"

archive="${workdir}/screen-${version}.tar.gz"

curl -fsSL --connect-timeout 20 --retry 5 --retry-delay 2 --retry-all-errors \
  "${source_url}" -o "${archive}" || \
curl -fsSL --connect-timeout 20 --retry 5 --retry-delay 2 --retry-all-errors \
  "${fallback_url}" -o "${archive}"

printf '%s  %s\n' "${source_sha256}" "${archive}" | sha256sum -c -

tar -xzf "${archive}" -C "${workdir}"
cp -a /build/packaging/debian "${workdir}/screen-${version}/debian"

cd "${workdir}/screen-${version}"
dpkg-buildpackage -us -uc -b
cp "../screen_${deb_version}_amd64.deb" "${outdir}/"
