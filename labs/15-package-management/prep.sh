#!/bin/bash

# Prepare ubuntu-01
docker exec lab-ubuntu-01 bash -c '
rm -rf /tmp/upskill-15
mkdir -p /tmp/upskill-15
rm -f /tmp/upskill-15/ubuntu-*.txt
rm -f /tmp/upskill-15/dnf-*.txt
rm -f /tmp/upskill-15/package-manager-*.txt
rm -f /tmp/upskill-15/why-*.txt
rm -f /tmp/upskill-15/version-*.txt
'

# Prepare alma-01
docker exec lab-alma-01 bash -c '
rm -rf /tmp/upskill-15
mkdir -p /tmp/upskill-15
rm -f /tmp/upskill-15/alma-*.txt
rm -f /tmp/upskill-15/dnf-*.txt
rm -f /tmp/upskill-15/package-manager-*.txt
rm -f /tmp/upskill-15/why-*.txt
rm -f /tmp/upskill-15/version-*.txt
' 2>/dev/null || true

# Prepare suse-01
docker exec lab-suse-01 bash -c '
rm -rf /tmp/upskill-15
mkdir -p /tmp/upskill-15
rm -f /tmp/upskill-15/suse-*.txt
rm -f /tmp/upskill-15/package-manager-*.txt
rm -f /tmp/upskill-15/why-*.txt
rm -f /tmp/upskill-15/version-*.txt
' 2>/dev/null || true
