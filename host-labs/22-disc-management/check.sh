#!/bin/bash

set -e

echo "=== Lab 22: Disc Management - Check ==="

check_file() {
  if [ ! -f "$1" ]; then
    echo "FAIL: $1 missing"
    exit 1
  fi
}

# Part 1: Check ext4
if ! df | grep -q "/dev/sdb1.*/mnt/ext4-data.*ext4"; then
  echo "FAIL: /dev/sdb1 not mounted with ext4 at /mnt/ext4-data"
  exit 1
fi
echo "OK:   ext4 partition mounted"

check_file "/root/upskill-22/sdb1-mounted.txt"
if ! grep -q "sdb1" /root/upskill-22/sdb1-mounted.txt; then
  echo "FAIL: sdb1-mounted.txt should show sdb1 mount"
  exit 1
fi

if [ ! -f /mnt/ext4-data/test1.txt ]; then
  echo "FAIL: test files missing on ext4 mount"
  exit 1
fi
echo "OK:   ext4 test files created"

# Part 2: Check XFS
if ! df | grep -q "/dev/sdc1.*/mnt/xfs-data.*xfs"; then
  echo "FAIL: /dev/sdc1 not mounted with XFS at /mnt/xfs-data"
  exit 1
fi
echo "OK:   XFS partition mounted"

check_file "/root/upskill-22/sdc1-mounted.txt"
if ! grep -q "sdc1" /root/upskill-22/sdc1-mounted.txt; then
  echo "FAIL: sdc1-mounted.txt should show sdc1 mount"
  exit 1
fi
echo "OK:   XFS mounted correctly"

# Part 3: Check fstab
check_file "/root/upskill-22/fstab-entries.txt"
if ! grep -q "UUID=" /root/upskill-22/fstab-entries.txt; then
  echo "FAIL: fstab-entries.txt should contain UUID entries"
  exit 1
fi
echo "OK:   fstab entries documented"

if ! grep -q "/mnt/ext4-data" /etc/fstab || ! grep -q "/mnt/xfs-data" /etc/fstab; then
  echo "FAIL: /etc/fstab missing mount entries for both partitions"
  exit 1
fi
echo "OK:   /etc/fstab updated with persistent mounts"

# Part 4: Check properties
check_file "/root/upskill-22/sdb1-properties.txt"
check_file "/root/upskill-22/sdc1-properties.txt"
check_file "/root/upskill-22/filesystem-comparison.txt"

echo ""
echo "OK:   All disc management tasks completed!"
