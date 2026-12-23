#!/usr/bin/env bash
# Build the lab image once (does not apt install on the host).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
IMAGE="${BSP_LAB_IMAGE:-linux-bsp-learn:22.04}"

docker build -t "$IMAGE" -f "$ROOT/docker/Dockerfile" "$ROOT/docker"
echo "Built: $IMAGE"
echo "Next: $ROOT/scripts/docker-shell.sh"