FROM ubuntu:22.04 AS build

ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    ca-certificates \
    curl \
    debhelper \
    dpkg-dev \
    gawk \
    libcrypt-dev \
    libncurses-dev \
    libpam0g-dev \
    libutempter-dev \
    patch \
    quilt \
    xz-utils \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /build
COPY packaging /build/packaging
COPY scripts /build/scripts

RUN bash /build/scripts/build-deb.sh

FROM scratch AS package
COPY --from=build /out/ /
