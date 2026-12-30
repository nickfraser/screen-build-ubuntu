# GNU Screen 5.0.4 for Ubuntu 22.04

Builds an amd64 `.deb` for GNU Screen 5.0.4 in an `ubuntu:22.04` Docker container. The package includes PAM and utmp support, uses `/run/screen` for sockets, and installs `/etc/screenrc` and `/etc/pam.d/screen`.

## Requirements

- Docker with BuildKit
- Network access for the Ubuntu image, apt packages, and upstream source

No host compiler or packaging tools are required.

## Build

```sh
./build.sh
```

This downloads and SHA-256-verifies `screen-5.0.4.tar.gz`, applies the glibc compatibility patch, builds and packages Screen, and writes:

```text
dist/screen_5.0.4-1~jammy1_amd64.deb
```

The script prints the artifact size and SHA-256. Pass an output directory to override `dist/`:

```sh
./build.sh /path/to/output
```

## Rebuild

Re-run `./build.sh`. Docker reuses cached layers; changes to `Dockerfile`, `packaging/`, or `scripts/` invalidate the relevant layers.

For a fully clean rebuild, bypass the cache:

```sh
docker build --no-cache --platform linux/amd64 --target package \
  --output type=local,dest=dist .
```

## Install

```sh
sudo apt install ./dist/screen_5.0.4-1~jammy1_amd64.deb
```

## Updating

Version and checksum pins are in `scripts/build-deb.sh`; the expected artifact name is also in `build.sh`. Update `packaging/debian/changelog` when changing the package version. Debian packaging logic is under `packaging/debian/`, including patches in `packaging/debian/patches/`.
