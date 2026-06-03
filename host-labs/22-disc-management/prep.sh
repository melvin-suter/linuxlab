#!/bin/bash

set -e

echo "=== Lab 22: Disc Management - Preparation ==="

# Back up fstab
if [ ! -f /root/fstab.backup ]; then
  echo "Backing up /etc/fstab..."
  cp /etc/fstab /root/fstab.backup
fi

# Create output directory
mkdir -p /root/upskill-22

# Unmount if mounted
echo "Unmounting /dev/sdb1 and /dev/sdc1 if mounted..."
umount /mnt/ext4-data 2>/dev/null || true
umount /mnt/xfs-data 2>/dev/null || true

# Remove fstab entries for these mounts
if grep -q "/mnt/ext4-data\|/mnt/xfs-data" /etc/fstab; then
  echo "Removing old fstab entries..."
  sed -i '/\/mnt\/ext4-data/d' /etc/fstab
  sed -i '/\/mnt\/xfs-data/d' /etc/fstab
fi

# Wipe the disks and remove partitions
echo "Wiping /dev/sdb..."
dd if=/dev/zero of=/dev/sdb bs=1M count=10 2>/dev/null || true
parted -s /dev/sdb mklabel gpt 2>/dev/null || true

echo "Wiping /dev/sdc..."
dd if=/dev/zero of=/dev/sdc bs=1M count=10 2>/dev/null || true
parted -s /dev/sdc mklabel gpt 2>/dev/null || true

# Clear any previous partitions
sgdisk -Z /dev/sdb 2>/dev/null || true
sgdisk -Z /dev/sdc 2>/dev/null || true

echo "✓ Disks prepared and ready for partitioning"
echo "  - /etc/fstab backed up to /root/fstab.backup"
echo "  - /dev/sdb and /dev/sdc wiped and cleared"
