#!/bin/bash
# Rebuilds the practice images. Needs: e2fsprogs (mkfs.ext4 -d, debugfs). No root needed.
set -e
cd "$(dirname "$0")"; mkdir -p images
# --- Practical 2: USB image with files, then deleted
dd if=/dev/zero of=images/usb.img bs=1M count=32 status=none
mkfs.ext4 -q -F -d carving_files images/usb.img
sha256sum carving_files/* > images/original_file_hashes.txt
sha256sum images/usb.img_before_delete 2>/dev/null || true
for f in $(ls carving_files); do debugfs -w -R "rm $f" images/usb.img >/dev/null 2>&1; done
sha256sum images/usb.img > images/usb.img.sha256
# --- Practicals 5 and 6: suspect Linux evidence image
dd if=/dev/zero of=images/suspect.img bs=1M count=16 status=none
mkfs.ext4 -q -F -d evidence_tree images/suspect.img
sha256sum images/suspect.img > images/suspect.img.sha256
echo "Done. Images in ./images"
