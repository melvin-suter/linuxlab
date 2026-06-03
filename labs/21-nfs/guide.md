# 21 - NFS (Network File System)

This lab shows you how to export a directory via NFS and mount it on a remote system.

## Part 1: Setting up NFS Server on ubuntu-01

Tasks:
* Use ubuntu-01 container.
* Install NFS server: `apt install -y nfs-kernel-server`.
* Create a shared directory: `mkdir -p /srv/shared-data`.
* Create test files in the shared directory: `touch /srv/shared-data/test{1,2,3}.txt`.
* Configure NFS exports in `/etc/exports` to export `/srv/shared-data` to all clients.
* Apply the exports with `exportfs -ra`.
* Verify exports with `exportfs -v` and save output to `/tmp/upskill-21/nfs-exports.txt`.

## Part 2: Mounting NFS on ubuntu-02

Tasks:
* Use ubuntu-02 container.
* Install NFS client: `apt install -y nfs-common`.
* Create a mount point: `mkdir -p /mnt/nfs-data`.
* Mount the NFS export from ubuntu-01: `mount -t nfs ubuntu-01:/srv/shared-data /mnt/nfs-data`.
* List the mounted contents: `ls -la /mnt/nfs-data` and save to `/tmp/upskill-21/nfs-mount-contents.txt`.
* Verify you can read files: `cat /mnt/nfs-data/test1.txt` and save output to `/tmp/upskill-21/nfs-file-content.txt`.

## Part 3: Persistent NFS Mount via fstab

Tasks:
* On ubuntu-02: Add the NFS mount to `/etc/fstab` so it mounts automatically on reboot.
* The `/etc/fstab` entry format: `ubuntu-01:/srv/shared-data /mnt/nfs-data nfs defaults 0 0`
* Save your fstab entry to `/tmp/upskill-21/fstab-nfs-entry.txt`.
* Test remounting with `mount -a` to verify the entry works.
* Document the purpose of each field in the fstab entry in `/tmp/upskill-21/fstab-fields.txt`.

## Part 4: Creating and accessing files

Tasks:
* On ubuntu-02, create a new file in the mounted NFS directory: `echo "created from client" > /mnt/nfs-data/client-file.txt`.
* Verify on ubuntu-01 that the file exists: `cat /srv/shared-data/client-file.txt` and save to `/tmp/upskill-21/server-sees-client-file.txt`.
* Save a note about the advantages of NFS to `/tmp/upskill-21/nfs-benefits.txt`.
