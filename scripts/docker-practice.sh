#!/usr/bin/env bash
# Run make practice inside the container (lab01/03/04, no insmod).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
IMAGE="${BSP_LAB_IMAGE:-linux-bsp-learn:22.04}"

if ! docker image inspect "$IMAGE" >/dev/null 2>&1; then
  echo "Image $IMAGE not found — building (first time only)..."
  "$ROOT/scripts/docker-build.sh"
fi

docker run --rm \
  -v "$ROOT:/work" \
  -w /work \
  "$IMAGE" \
  bash -lc 'make practice && echo && echo "Tip: read labs/lab01-dts/virt-adc-sensor.dts and labs/lab03-mmap-sim/mmio_sim.c next."'