#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"

lb clean

lb config \
  --distribution bookworm \
  --architecture amd64 \
  --binary-images iso-hybrid \
  --debian-installer false \
  --apt-recommends false \
  --bootappend-live "boot=live components quiet" \
  --iso-volume "THINRDP_INSTALL" \
  --memtest none

lb build
echo "ISO gebaut: $(pwd)/live-image-amd64.hybrid.iso"
