#!/usr/bin/env bash
# Optional host packages for BSP learning (QEMU, build essentials, dtc)
set -euo pipefail

if [[ "$(id -u)" -ne 0 ]]; then
  echo "Re-run with sudo: sudo $0"
  exit 1
fi

export DEBIAN_FRONTEND=noninteractive
apt-get update -qq
apt-get install -y --no-install-recommends \
  build-essential \
  gcc-12 \
  gcc-aarch64-linux-gnu \
  g++-aarch64-linux-gnu \
  device-tree-compiler \
  qemu-system-arm \
  qemu-system-arm64 \
  qemu-user-static \
  flex bison bc \
  libssl-dev \
  libncurses-dev \
  python3-pip \
  repo 2>/dev/null || true

echo "Done. Run: ./scripts/check-env.sh"