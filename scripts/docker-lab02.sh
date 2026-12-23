#!/usr/bin/env bash
# lab02 needs the *host* running kernel headers and insmod — isolated in a privileged
# container so the laptop stays without gcc-12 / loaded modules on the host shell habit.
# Still uses host /lib/modules and /usr/src (read-only). Unload with: sudo rmmod hello_bsp
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
IMAGE="${BSP_LAB_IMAGE:-linux-bsp-learn:22.04}"

if ! docker image inspect "$IMAGE" >/dev/null 2>&1; then
  "$ROOT/scripts/docker-build.sh"
fi

KVER="$(uname -r)"
if [[ ! -d "/lib/modules/${KVER}/build" ]]; then
  echo "Host kernel headers missing: /lib/modules/${KVER}/build"
  echo "Install on host once: sudo apt install linux-headers-${KVER}"
  echo "(This is headers only — lighter than full gcc-12 on host for daily work.)"
  exit 1
fi

docker run --rm -it --privileged \
  -v "$ROOT:/work" \
  -v "/lib/modules:/lib/modules:ro" \
  -v "/usr/src:/usr/src:ro" \
  -w /work \
  "$IMAGE" \
  bash -lc "
    set -e
    make -C labs/lab02-kmod clean
    make -C labs/lab02-kmod all
    echo
    echo 'Built labs/lab02-kmod/hello_bsp.ko'
    echo 'Load (inside this container):  insmod labs/lab02-kmod/hello_bsp.ko'
    echo 'Check:  dmesg | tail -5'
    echo 'Unload: rmmod hello_bsp'
    exec bash
  "