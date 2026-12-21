#!/usr/bin/env bash
# Environment check for linux_bsp labs (no sudo required)
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
PASS=0
WARN=0

ok()  { echo "[OK]   $*"; PASS=$((PASS + 1)); }
warn(){ echo "[WARN] $*"; WARN=$((WARN + 1)); }
fail(){ echo "[FAIL] $*"; exit 1; }

echo "=== linux_bsp environment check ==="
echo "ROOT=$ROOT"
echo "kernel: $(uname -r) arch: $(uname -m)"
echo

command -v gcc >/dev/null && ok "gcc: $(gcc --version | head -1)" || fail "gcc not found"
command -v make >/dev/null && ok "make" || fail "make not found"
command -v git >/dev/null && ok "git" || warn "git missing"

if command -v aarch64-linux-gnu-gcc >/dev/null; then
  ok "aarch64-linux-gnu-gcc: $(aarch64-linux-gnu-gcc --version | head -1)"
else
  warn "aarch64-linux-gnu-gcc not found — install: sudo apt install gcc-aarch64-linux-gnu"
fi

command -v dtc >/dev/null && ok "dtc (device-tree compiler)" || warn "dtc missing — sudo apt install device-tree-compiler"

KBUILD="/lib/modules/$(uname -r)/build"
if [[ -d "$KBUILD" ]]; then
  ok "kernel headers: $KBUILD"
else
  warn "kernel headers missing — sudo apt install linux-headers-$(uname -r)"
fi

if command -v gcc-12 >/dev/null; then
  ok "gcc-12 (matches Ubuntu 6.8 kernel kbuild)"
else
  warn "gcc-12 missing — lab02 kmod needs: sudo apt install gcc-12"
fi

for cmd in bc python3; do
  command -v "$cmd" >/dev/null && ok "$cmd" || warn "$cmd missing"
done

if command -v qemu-system-aarch64 >/dev/null; then
  ok "qemu-system-aarch64 (optional lab extension)"
else
  warn "qemu-system-aarch64 not installed — run ./scripts/setup-deps.sh for boot simulation"
fi

echo
echo "Summary: $PASS checks OK, $WARN warnings."
if [[ $WARN -gt 0 ]]; then
  echo "Warnings are OK for lab01–04; install deps for full experience."
fi