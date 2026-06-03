#!/bin/bash

set -e

echo "=== Lab 23: LVM - Preparation ==="

# Back up fstab
if [ ! -f /root/fstab.backup ]; then
  echo "Backing up /etc/fstab..."
  cp /etc/fstab /root/fstab.backup
fi

# Create output directory
mkdir -p /root/upskill-23

# Unmount if mounted
echo "Unmounting LVM volumes if mounted..."
umount /mnt/lv-data 2>/dev/null || true
umount /mnt/lv-backup 2>/dev/null || true

# Remove LVM volumes and groups
echo "Removing existing LVM setup..."
lvremove -f /dev/vg-storage/lv-data 2>/dev/null || true
lvremove -f /dev/vg-storage/lv-backup 2>/dev/null || true
vgremove -f vg-storage 2>/dev/null || true
pvremove -f /dev/sdd /dev/sde 2>/dev/null || true
pvremove -f /dev/sdd1 2>/dev/null || true

# Remove fstab entries for LVM mounts
if grep -q "/mnt/lv-data\|/mnt/lv-backup" /etc/fstab; then
  sed -i '/\/mnt\/lv-data/d' /etc/fstab
  sed -i '/\/mnt\/lv-backup/d' /etc/fstab
fi

# Wipe the disks
echo "Wiping /dev/sdd and /dev/sde..."
dd if=/dev/zero of=/dev/sdd bs=1M count=10 2>/dev/null || true
dd if=/dev/zero of=/dev/sde bs=1M count=10 2>/dev/null || true

# Clear partition tables
parted -s /dev/sdd mklabel gpt 2>/dev/null || true
parted -s /dev/sde mklabel gpt 2>/dev/null || true

sgdisk -Z /dev/sdd 2>/dev/null || true
sgdisk -Z /dev/sde 2>/dev/null || true

# Create mount point
mkdir -p /mnt/lv-data /mnt/lv-backup

echo "✓ LVM setup wiped and ready"
echo "  - /etc/fstab backed up to /root/fstab.backup"
echo "  - /dev/sdd and /dev/sde wiped"
