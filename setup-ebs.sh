#!/usr/bin/env bash
set -euo pipefail

MOUNT_POINT="/mnt/data-store"

echo "=== Available block devices ==="
lsblk -o NAME,PATH,SIZE,TYPE,FSTYPE,MOUNTPOINTS,MODEL

echo
read -r -p "Enter the whole-disk device name (example: xvdf or nvme1n1): " DEV_NAME
DEV_PATH="/dev/${DEV_NAME}"

if [[ ! "$DEV_NAME" =~ ^[a-zA-Z0-9._-]+$ ]] || [[ ! -b "$DEV_PATH" ]]; then
  echo "Error: '$DEV_PATH' is not a valid block device."
  exit 1
fi

ROOT_SOURCE="$(findmnt -n -o SOURCE /)"
ROOT_DISK_NAME="$(lsblk -s -n -o NAME "$ROOT_SOURCE" 2>/dev/null | tail -n1 || true)"
if [[ -n "$ROOT_DISK_NAME" && "$DEV_PATH" == "/dev/$ROOT_DISK_NAME" ]]; then
  echo "Error: Refusing to format the root disk."
  exit 1
fi

if lsblk -n -o MOUNTPOINTS "$DEV_PATH" | grep -q '[^[:space:]]'; then
  echo "Error: The selected device or one of its partitions is mounted."
  exit 1
fi

if lsblk -nr -o FSTYPE "$DEV_PATH" | grep -q '[^[:space:]]'; then
  echo "Error: A filesystem already exists on this device. Refusing to overwrite it."
  exit 1
fi

if [[ "$(lsblk -n -o TYPE "$DEV_PATH" | head -n1)" != "disk" ]]; then
  echo "Error: Select the whole disk device, not a partition."
  exit 1
fi

echo
echo "WARNING: Formatting $DEV_PATH will permanently destroy data on it."
lsblk "$DEV_PATH"
read -r -p "To confirm, type exactly: FORMAT $DEV_NAME : " CONFIRM
if [[ "$CONFIRM" != "FORMAT $DEV_NAME" ]]; then
  echo "Confirmation did not match. No changes made."
  exit 1
fi

echo "=== Creating ext4 filesystem on $DEV_PATH ==="
sudo mkfs.ext4 "$DEV_PATH"

echo "=== Creating mount directory ==="
sudo mkdir -p "$MOUNT_POINT"

echo "=== Mounting volume ==="
sudo mount "$DEV_PATH" "$MOUNT_POINT"

echo "=== Writing and verifying test data ==="
echo "Persistent EBS Test File" | sudo tee "$MOUNT_POINT/file.txt" >/dev/null
sudo cat "$MOUNT_POINT/file.txt"

echo "=== Setup complete ==="
df -h "$MOUNT_POINT"
