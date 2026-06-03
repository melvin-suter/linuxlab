#!/bin/bash

docker exec lab-ubuntu-01 bash -c '
rm -rf /tmp/upskill-06
mkdir -p /tmp/upskill-06
cat > /tmp/upskill-06/app.conf <<EOF
enabled=false
port=8080
EOF
cat > /tmp/upskill-06/test.conf <<EOF
version=1.0
mode=development
EOF
cat > /tmp/upskill-06/db.conf <<EOF
host=localhost
port=5432
EOF
cat > /tmp/upskill-06/cache.conf <<EOF
type=redis
maxsize=1024
EOF
'
