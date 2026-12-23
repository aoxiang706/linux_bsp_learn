#!/usr/bin/env bash
# Interactive shell with repo mounted. Host kernel unchanged; no host apt.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
IMAGE="${BSP_LAB_IMAGE:-linux-bsp-learn:22.04}"

if ! docker image inspect "$IMAGE" >/dev/null 2>&1; then
  echo "Image $IMAGE not found — building (first time only)..."
  "$ROOT/scripts/docker-build.sh"
fi

exec docker run --rm -it \
  -v "$ROOT:/work" \
  -w /work \
  "$IMAGE" \
  bash