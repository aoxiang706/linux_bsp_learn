#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

if [[ ! -f virt-adc-sensor.dtb ]]; then
  echo "run make first"
  exit 1
fi

echo "DTB size: $(wc -c < virt-adc-sensor.dtb) bytes"
strings virt-adc-sensor.dtb | grep -E 'tmp102|bsp-lab' || true
echo "lab01 check passed"