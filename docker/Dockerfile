# BSP lab environment — install packages inside the image, not on the host.
FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update -qq && apt-get install -y --no-install-recommends \
    build-essential \
    gcc-12 \
    gcc-aarch64-linux-gnu \
    device-tree-compiler \
    make \
    git \
    bc \
    python3 \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /work