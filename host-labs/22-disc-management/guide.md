# 22 - Disk management and partitioning

This lab shows you how to partition disks, create filesystems (ext4 and XFS), and mount them. You'll work directly on the host system's unused disks.

## Requirements

- Disks: `/dev/sdb` and `/dev/sdc` (at least 10GB each, will be erased)
- Root access required

## Part 1: Partition sdb with ext4

Tasks:
* Use `fdisk` or `parted` to partition `/dev/sdb`:
  - Create one primary partition of 5GB
  - Create a second primary partition using the remaining space
* Format the first partition with ext4: `mkfs.ext4 /dev/sdb1`
* Creates mount point: `mkdir -p /mnt/ext4-data`
* Mount the partition: `mount /dev/sdb1 /mnt/ext4-data`
* Verify with `df -h | grep sdb1` and save to `/root/upskill-22/sdb1-mounted.txt`
* Create test files: `touch /mnt/ext4-data/test{1,2,3}.txt`

## Part 2: Partition sdc with XFS

Tasks:
* Use `fdisk` or `parted` to partition `/dev/sdc`:
  - Create one partition using the entire disk
* Check if xfs tools are installed: `apt install -y xfsprogs`
* Format with XFS: `mkfs.xfs /dev/sdc1`
* Create mount point: `mkdir -p /mnt/xfs-data`
* Mount the partition: `mount /dev/sdc1 /mnt/xfs-data`
* Verify with `df -h | grep sdc1` and save to `/root/upskill-22/sdc1-mounted.txt`
* Compare ext4 and XFS in `/root/upskill-22/ext4-vs-xfs.txt` (advantages/disadvantages)

## Part 3: Add to fstab for persistent mounts

Tasks:
* Get the UUID of both partitions: `blkid /dev/sdb1 /dev/sdc1`
* Add both to `/etc/fstab` using their UUIDs (not device names):
  - Format: `UUID=<uuid> <mount_point> <filesystem> defaults 0 0`
* Verify entries in `/etc/fstab` are correct
* Save the fstab entries to `/root/upskill-22/fstab-entries.txt`
* Test with `mount -a` (both should already be mounted, this just verifies)

## Part 4: Verify filesystem properties

Tasks:
* Run `tune2fs -l /dev/sdb1` for ext4 properties and save to `/root/upskill-22/sdb1-properties.txt`
* Run `xfs_info /mnt/xfs-data` for XFS properties and save to `/root/upskill-22/sdc1-properties.txt`
* Explain in `/root/upskill-22/filesystem-comparison.txt` the differences between ext4 and XFS

## Important Notes

- Disks will be completely erased during `prep.sh`
- Always backup your `/etc/fstab` before making changes
- Use UUIDs instead of device names in fstab (more reliable)
