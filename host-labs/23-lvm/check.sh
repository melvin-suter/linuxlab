#!/bin/bash

set -e

echo "=== Lab 23: LVM - Check ==="

check_file() {
  if [ ! -f "$1" ]; then
    echo "FAIL: $1 missing"
    exit 1
  fi
}

# Part 1: Check Physical Volumes
check_file "/root/upskill-23/pvs-list.txt"
check_file "/root/upskill-23/pvdisplay.txt"

if ! grep -q "/dev/sdd\|/dev/sde" /root/upskill-23/pvs-list.txt; then
  echo "FAIL: pvs-list.txt should show sdd and sde"
  exit 1
fi
echo "OK:   Physical volumes created"

# Part 2: Check Volume Groups
check_file "/root/upskill-23/vgs-list.txt"
check_file "/root/upskill-23/vgdisplay.txt"
check_file "/root/upskill-23/vg-capacity.txt"

if ! grep -q "vg-storage" /root/upskill-23/vgs-list.txt; then
  echo "FAIL: vgs-list.txt should show vg-storage"
  exit 1
fi
echo "OK:   Volume group created"

# Part 3: Check Logical Volumes
check_file "/root/upskill-23/lvs-list.txt"
check_file "/root/upskill-23/lv-mounts.txt"

if ! grep -q "lv-data\|lv-backup" /root/upskill-23/lvs-list.txt; then
  echo "FAIL: lvs-list.txt should show lv-data and lv-backup"
  exit 1
fi

if ! df | grep -q "/mnt/lv-data" || ! df | grep -q "/mnt/lv-backup"; then
  echo "FAIL: LV mounts not found in df output"
  exit 1
fi
echo "OK:   Logical volumes created and mounted"

# Part 4: Check Resizing
check_file "/root/upskill-23/lv-extended.txt"
check_file "/root/upskill-23/resize-steps.txt"

if ! grep -q "15G\|15.00g" /root/upskill-23/lv-extended.txt; then
  echo "FAIL: lv-extended.txt should show 15G size"
  exit 1
fi
echo "OK:   Logical volumes resized"

# Part 5: Check fstab and documentation
check_file "/root/upskill-23/fstab-lvm-entries.txt"
check_file "/root/upskill-23/lvm-notes.txt"

if ! grep -q "/mnt/lv-data\|/mnt/lv-backup" /etc/fstab; then
  echo "FAIL: /etc/fstab missing LV mount entries"
  exit 1
fi
echo "OK:   fstab updated with LV entries"

echo ""
echo "OK:   All LVM tasks completed!"
