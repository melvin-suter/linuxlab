# 23 - Logical Volume Management (LVM)

This lab shows you how to use LVM to create flexible, resizable storage. You'll work directly on the host system's unused disks.

## Requirements

- Disks: `/dev/sdd` and `/dev/sde` (at least 10GB each, will be erased)
- LVM tools: `apt install -y lvm2`
- Root access required

## Understanding LVM

LVM allows you to:
- Combine multiple physical disks into one "pool"
- Create logical volumes with any size
- Resize volumes without unmounting
- Snapshot volumes for backup

Hierarchy: **Physical Volume (PV)** → **Volume Group (VG)** → **Logical Volume (LV)**

## Part 1: Create Physical Volumes

Tasks:
* Install LVM tools: `apt install -y lvm2`
* Create physical volumes from **entire disks**:
  - `pvcreate /dev/sdd /dev/sde`
* Also partition `/dev/sdd` first to test mixed scenario:
  - Use `fdisk` to create a 5GB partition on `/dev/sdd`
  - Create another PV from that partition: `pvcreate /dev/sdd1`
* List physical volumes: `pvs` and save to `/root/upskill-23/pvs-list.txt`
* Show detailed info: `pvdisplay` and save to `/root/upskill-23/pvdisplay.txt`

## Part 2: Create Volume Groups

Tasks:
* Create a volume group from the sdd and sde disks:
  - `vgcreate vg-storage /dev/sdd /dev/sde`
* List volume groups: `vgs` and save to `/root/upskill-23/vgs-list.txt`
* Show detailed vg info: `vgdisplay vg-storage` and save to `/root/upskill-23/vgdisplay.txt`
* Document the total capacity available in `/root/upskill-23/vg-capacity.txt`

## Part 3: Create Logical Volumes

Tasks:
* Create a 10GB logical volume: `lvcreate -L 10G -n lv-data vg-storage`
* Create another 5GB logical volume: `lvcreate -L 5G -n lv-backup vg-storage`
* List logical volumes: `lvs` and save to `/root/upskill-23/lvs-list.txt`
* Create ext4 filesystem on both:
  - `mkfs.ext4 /dev/vg-storage/lv-data`
  - `mkfs.ext4 /dev/vg-storage/lv-backup`
* Create mount points and mount both volumes
* Verify mounts with `df -h` and save to `/root/upskill-23/lv-mounts.txt`

## Part 4: Resize Logical Volumes

Tasks:
* Extend lv-data to 15GB:
  - `lvextend -L 15G /dev/vg-storage/lv-data`
  - `resize2fs /dev/vg-storage/lv-data`
* Verify new size: `lvs` and save to `/root/upskill-23/lv-extended.txt`
* Shrink lv-backup to 3GB (WITHOUT umounting, test it):
  - First unmount: `umount /mnt/lv-backup`
  - `lvreduce -L 3G /dev/vg-storage/lv-backup`
  - `resize2fs /dev/vg-storage/lv-backup`
  - Remount and verify
* Document the resizing steps in `/root/upskill-23/resize-steps.txt`

## Part 5: Add to fstab and document

Tasks:
* Add LV mounts to `/etc/fstab` using their device paths
* Save fstab entries to `/root/upskill-23/fstab-lvm-entries.txt`
* Create a comprehensive guide in `/root/upskill-23/lvm-notes.txt` explaining:
  - The advantages of LVM over regular partitions
  - Why flexibility and resizing are important
  - When you would use LVM in production

## Important Notes

- LVM allows resizing **without losing data** (usually)
- Reducing volume sizes is dangerous - always backup first
- LVM can span multiple disks automatically
- Physical extent (PE) size affects performance

