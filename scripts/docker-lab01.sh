#!/usr/bin/env bash
# Lab01 only: dtc compile + decompile inside container.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
IMAGE="${BSP_LAB_IMAGE:-linux-bsp-learn:22.04}"

if ! docker image inspect "$IMAGE" >/dev/null 2>&1; then
  "$ROOT/scripts/docker-build.sh"
fi

docker run --rm \
  -v "$ROOT:/work" \
  -w /work \
  "$IMAGE" \
  bash -lc 'make -C labs/lab01-dts all decompile check'