#!/bin/bash

set -e

echo "=== Lab 24: ZFS - Check ==="

check_file() {
  if [ ! -f "$1" ]; then
    echo "FAIL: $1 missing"
    exit 1
  fi
}

check_file "/root/upskill-24/zpool-list.txt"
check_file "/root/upskill-24/zpool-status-mirror.txt"
check_file "/root/upskill-24/mirror-mount.txt"
check_file "/root/upskill-24/zpool-list-all.txt"
check_file "/root/upskill-24/zpool-status-raidz.txt"
check_file "/root/upskill-24/raidz-mount.txt"
check_file "/root/upskill-24/degraded-status.txt"
check_file "/root/upskill-24/resilver-status.txt"
check_file "/root/upskill-24/snapshots.txt"
check_file "/root/upskill-24/snapshot-restore.txt"
check_file "/root/upskill-24/pool-properties.txt"
check_file "/root/upskill-24/dataset-properties.txt"
check_file "/root/upskill-24/compression-enabled.txt"
check_file "/root/upskill-24/zfs-benefits.txt"

# Validate mirror pool
if ! grep -q "zfs-mirror" /root/upskill-24/zpool-list.txt; then
  echo "FAIL: zpool-list.txt should include zfs-mirror"
  exit 1
fi

if ! grep -q "zfs-mirror/data" /root/upskill-24/mirror-mount.txt; then
  echo "FAIL: mirror-mount.txt should show zfs-mirror/data"
  exit 1
fi

# Validate raidz pool
if ! grep -q "zfs-raidz" /root/upskill-24/zpool-list-all.txt; then
  echo "FAIL: zpool-list-all.txt should include zfs-raidz"
  exit 1
fi

if ! grep -q "zfs-raidz/backup" /root/upskill-24/raidz-mount.txt; then
  echo "FAIL: raidz-mount.txt should show zfs-raidz/backup"
  exit 1
fi

# Validate snapshot restore
if ! grep -q "important data" /root/upskill-24/snapshot-restore.txt; then
  echo "FAIL: snapshot-restore.txt should contain restored file contents"
  exit 1
fi

# Validate compression enabled
if ! grep -q "compression.*lz4\|lz4" /root/upskill-24/compression-enabled.txt; then
  echo "FAIL: compression-enabled.txt should show lz4 enabled"
  exit 1
fi

echo "OK:   ZFS lab outputs exist and basic checks passed"
