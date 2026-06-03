#!/bin/bash

set -e

echo "=== Lab 24: ZFS - Preparation ==="

# Back up fstab
if [ ! -f /root/fstab.backup ]; then
  echo "Backing up /etc/fstab..."
  cp /etc/fstab /root/fstab.backup
fi

# Create output directory
mkdir -p /root/upskill-24

# Destroy existing ZFS pools
echo "Removing existing ZFS pools..."
zpool destroy -f zfs-mirror 2>/dev/null || true
zpool destroy -f zfs-raidz 2>/dev/null || true

# Install ZFS tools
echo "Installing ZFS tools..."
apt-get update >/dev/null 2>&1
apt-get install -y zfsutils-linux >/dev/null 2>&1

# Wipe all four disks
echo "Wiping disks..."
for disk in sdb sdc sdd sde; do
  echo "  Wiping /dev/$disk..."
  dd if=/dev/zero of=/dev/$disk bs=1M count=10 2>/dev/null || true
  
  # Clear partition tables
  parted -s /dev/$disk mklabel gpt 2>/dev/null || true
  sgdisk -Z /dev/$disk 2>/dev/null || true
done

echo "✓ ZFS setup wiped and ready"
echo "  - /etc/fstab backed up to /root/fstab.backup"
echo "  - All disks cleared"
