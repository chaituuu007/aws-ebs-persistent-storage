#!/bin/bash
set -e

MOUNT_POINT="/mnt/data-store"

echo "=== Available Block Devices ==="
lsblk

echo ""
read -p "Enter block device identifier to format (e.g. xvdf or nvme1n1): " DEV_NAME
DEV_PATH="/dev/${DEV_NAME}"

if [ ! -b "$DEV_PATH" ]; then
    echo "Error: Device $DEV_PATH does not exist."
    exit 1
fi

echo "=== Creating ext4 filesystem on $DEV_PATH ==="
sudo mkfs -t ext4 "$DEV_PATH"

echo "=== Creating mount directory at $MOUNT_POINT ==="
sudo mkdir -p "$MOUNT_POINT"

echo "=== Mounting volume ==="
sudo mount "$DEV_PATH" "$MOUNT_POINT"

echo "=== Writing test data ==="
echo "Persistent EBS Test File" | sudo tee "$MOUNT_POINT/file.txt"

echo "=== Verifying file content ==="
sudo cat "$MOUNT_POINT/file.txt"

echo "=== Setup complete ==="
df -h "$MOUNT_POINT"
