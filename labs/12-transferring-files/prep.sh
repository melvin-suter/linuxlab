#!/bin/bash

docker exec lab-ubuntu-01 bash -c 'rm -rf /tmp/upskill-12 && mkdir -p /tmp/upskill-12'
docker exec lab-ubuntu-02 bash -c '
userdel user1 2>/dev/null
useradd -m user1 2>/dev/null || true
echo "user1:userpw" | chpasswd
rm -rf /tmp/upskill-12
mkdir -p /tmp/upskill-12
echo "copied from ubuntu-02" > /tmp/upskill-12/source.txt
chmod 644 /tmp/upskill-12/source.txt
'
