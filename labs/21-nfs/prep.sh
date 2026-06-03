#!/bin/bash

# Prepare ubuntu-01 (NFS server)
docker exec lab-ubuntu-01 bash -c '
apt-get update >/dev/null 2>&1
apt-get install -y nfs-kernel-server >/dev/null 2>&1
rm -rf /srv/shared-data
mkdir -p /srv/shared-data
touch /srv/shared-data/test{1,2,3}.txt
cat > /etc/exports <<EOFEXPORTS
/srv/shared-data *(rw,sync,no_subtree_check)
EOFEXPORTS
exportfs -ra >/dev/null 2>&1
'

# Prepare ubuntu-02 (NFS client)
docker exec lab-ubuntu-02 bash -c '
apt-get update >/dev/null 2>&1
apt-get install -y nfs-common >/dev/null 2>&1
mkdir -p /mnt/nfs-data
rm -f /tmp/upskill-21/*.txt
' 2>/dev/null || true

# Prepare /tmp/upskill-21 on ubuntu-01
docker exec lab-ubuntu-01 bash -c '
rm -rf /tmp/upskill-21
mkdir -p /tmp/upskill-21
'
