#!/bin/bash

set -e

check_file() {
  if ! docker exec lab-"$1" bash -c "test -f $2"; then
    echo "FAIL: $2 missing on $1"
    exit 1
  fi
}

# Check Part 1: Server setup
check_file "ubuntu-01" "/tmp/upskill-21/nfs-exports.txt"

if ! docker exec lab-ubuntu-01 bash -c 'grep -q "/srv/shared-data" /tmp/upskill-21/nfs-exports.txt'; then
  echo "FAIL: nfs-exports.txt should list /srv/shared-data"
  exit 1
fi
echo "OK:   NFS server configured"

# Check Part 2: Client mount
check_file "ubuntu-02" "/tmp/upskill-21/nfs-mount-contents.txt"
check_file "ubuntu-02" "/tmp/upskill-21/nfs-file-content.txt"

if ! docker exec lab-ubuntu-02 bash -c 'grep -q "test1.txt\|test2.txt" /tmp/upskill-21/nfs-mount-contents.txt'; then
  echo "FAIL: nfs-mount-contents.txt should show test files"
  exit 1
fi
echo "OK:   NFS client mounted successfully"

# Check Part 3: fstab entry
check_file "ubuntu-02" "/tmp/upskill-21/fstab-nfs-entry.txt"
check_file "ubuntu-02" "/tmp/upskill-21/fstab-fields.txt"

if ! docker exec lab-ubuntu-02 bash -c 'grep -q "ubuntu-01.*nfs" /tmp/upskill-21/fstab-nfs-entry.txt'; then
  echo "FAIL: fstab-nfs-entry.txt should contain NFS fstab entry"
  exit 1
fi
echo "OK:   fstab entry documented"

# Check Part 4: File creation
check_file "ubuntu-01" "/tmp/upskill-21/server-sees-client-file.txt"
check_file "ubuntu-02" "/tmp/upskill-21/nfs-benefits.txt"

echo "OK:   NFS lab tasks completed"
