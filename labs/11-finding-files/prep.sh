#!/bin/bash

docker exec lab-ubuntu-01 bash -c '
rm -rf /tmp/upskill-11
mkdir -p /tmp/upskill-11/{etc,var/app,var/log,home,lib,tmp,usr/local/bin,opt}

# Create many .conf files in etc
for i in {1..8}; do
  echo "config=$i" > /tmp/upskill-11/etc/config-$i.conf
done
: > /tmp/upskill-11/etc/web.conf
: > /tmp/upskill-11/etc/database.conf
: > /tmp/upskill-11/etc/network.conf

# Create various files in var/app
for i in {1..5}; do
  echo "app=$i" > /tmp/upskill-11/var/app/app-$i.conf
  : > /tmp/upskill-11/var/app/data-$i.json
  : > /tmp/upskill-11/var/app/output-$i.log
done
: > /tmp/upskill-11/var/app/app.conf

# Create log files 
for i in {1..10}; do
  : > /tmp/upskill-11/var/log/system-$i.log
done

# Create document files in home
for i in {1..6}; do
  : > /tmp/upskill-11/home/document-$i.txt
  : > /tmp/upskill-11/home/readme-$i.md
done
: > /tmp/upskill-11/home/readme.txt

# Create library files
for i in {1..4}; do
  : > /tmp/upskill-11/lib/library-$i.so
  : > /tmp/upskill-11/lib/static-$i.a
done

# Create misc files in tmp
for i in {1..3}; do
  : > /tmp/upskill-11/tmp/tempfile-$i.tmp
  : > /tmp/upskill-11/tmp/cache-$i.dat
done

# Create scripts in usr/local/bin
for i in {1..4}; do
  : > /tmp/upskill-11/usr/local/bin/script-$i.sh
done

# Create misc files in opt
for i in {1..3}; do
  : > /tmp/upskill-11/opt/package-$i.tar.gz
  : > /tmp/upskill-11/opt/setup-$i.py
done

rm -f /tmp/upskill-11/found-configs.txt
'
