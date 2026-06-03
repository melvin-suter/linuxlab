# 24 - ZFS (Zettabyte File System)

This lab shows you how to use ZFS for enterprise-grade storage with built-in RAID, snapshots, and data integrity. You'll work directly on the host system's unused disks.

## Requirements

- Disks: `/dev/sdb`, `/dev/sdc`, `/dev/sdd`, `/dev/sde` (at least 10GB each, will be erased)
- ZFS tools: `apt install -y zfsutils-linux`
- Root access required

## Understanding ZFS

ZFS is a modern filesystem with:
- Built-in RAID (mirroring, striping, raidz)
- Automatic data integrity checking
- Snapshots and cloning
- No need to partition first - works on whole disks or partitions
- Self-healing capabilities

## Part 1: Create a Mirrored Pool

Tasks:
* Install ZFS: `apt install -y zfsutils-linux`
* Create a mirrored pool (RAID 1) using sdb and sdc:
  - `zpool create -f zfs-mirror mirror /dev/sdb /dev/sdc`
  - Note: Use whole disks, not partitions
* List pools: `zpool list` and save to `/root/upskill-24/zpool-list.txt`
* Show pool status: `zpool status zfs-mirror` and save to `/root/upskill-24/zpool-status-mirror.txt`
* Create a filesystem on the pool: `zfs create zfs-mirror/data`
* Mount point is automatically created at `/zfs-mirror/data`
* Create test files: `touch /zfs-mirror/data/test{1,2,3}.txt`
* Verify: `df -h | grep zfs-mirror` and save to `/root/upskill-24/mirror-mount.txt`

## Part 2: Create a RAID-Z Pool

Tasks:
* Create a RAID-Z1 pool using sdd and sde (and a partition from sdb if needed):
  - First, partition sdd and sde: `fdisk /dev/sdd` and `fdisk /dev/sde` (create one partition on each)
  - Create RAID-Z pool: `zpool create -f zfs-raidz raidz /dev/sdd /dev/sde`
  - Or use more disks if available
* List pools: `zpool list` again and save to `/root/upskill-24/zpool-list-all.txt`
* Show RAID-Z status: `zpool status zfs-raidz` and save to `/root/upskill-24/zpool-status-raidz.txt`
* Create filesystem: `zfs create zfs-raidz/backup`
* Verify mount: `df -h | grep zfs-raidz` and save to `/root/upskill-24/raidz-mount.txt`

## Part 3: Test Data Integrity and Self-healing

Tasks:
* Write a file to the mirrored pool:
  - `echo "important data" > /zfs-mirror/data/important.txt`
* Check pool status: `zpool status -v zfs-mirror`
* Simulate a disk failure by faulting one disk:
  - `zpool offline zfs-mirror /dev/sdb` (take disk offline, don't remove)
* Check status: `zpool status zfs-mirror` - should show degraded
* Save status to `/root/upskill-24/degraded-status.txt`
* Bring disk back online: `zpool online zfs-mirror /dev/sdb`
* ZFS will automatically resilver (sync data). Check: `zpool status zfs-mirror`
* Save resilver status to `/root/upskill-24/resilver-status.txt`

## Part 4: Create and restore snapshots

Tasks:
* Create a snapshot of the mirrored pool:
  - `zfs snapshot zfs-mirror/data@backup1`
* List snapshots: `zfs list -t snapshot` and save to `/root/upskill-24/snapshots.txt`
* Modify a file: `echo "modified" >> /zfs-mirror/data/important.txt`
* Restore from snapshot:
  - `zfs rollback zfs-mirror/data@backup1`
* Verify file was restored: `cat /zfs-mirror/data/important.txt`
* Save verify to `/root/upskill-24/snapshot-restore.txt`

## Part 5: Pool and dataset properties

Tasks:
* Show pool properties: `zpool get all zfs-mirror` and save to `/root/upskill-24/pool-properties.txt`
* Show dataset properties: `zfs get all zfs-mirror/data` and save to `/root/upskill-24/dataset-properties.txt`
* Enable compression on the RAID-Z dataset:
  - `zfs set compression=lz4 zfs-raidz/backup`
* Verify: `zfs get compression zfs-raidz/backup` and save to `/root/upskill-24/compression-enabled.txt`
* Document the benefits of ZFS in `/root/upskill-24/zfs-benefits.txt`

## Important Notes

- ZFS is often called "not production-ready" in Linux the way it is in FreeBSD, but it works well for learning
- RAID-Z is similar to RAID-5/6
- Snapshots are very space-efficient in ZFS
- ZFS has automatic checksumming to detect bit rot
- Data is self-healing when using mirrors or RAID-Z

