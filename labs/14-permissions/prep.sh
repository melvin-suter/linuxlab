#!/bin/bash

docker exec lab-ubuntu-01 bash -c '
groupadd analysts 2>/dev/null || true
groupadd developers 2>/dev/null || true
rm -rf /tmp/upskill-14
mkdir -p /tmp/upskill-14

# File 1: secret.txt - will be changed to 640 with analysts group
echo "classified penguin logistics" > /tmp/upskill-14/secret.txt
chmod 644 /tmp/upskill-14/secret.txt
chgrp root /tmp/upskill-14/secret.txt 2>/dev/null || true

# File 2: public.txt - should be world-readable
echo "this is public content" > /tmp/upskill-14/public.txt
chmod 600 /tmp/upskill-14/public.txt

# File 3: readable-only.txt - should become readable by owner
echo "sensitive data" > /tmp/upskill-14/readable-only.txt
chmod 000 /tmp/upskill-14/readable-only.txt

# File 4: writable.txt - should become writable by owner
echo "initial content" > /tmp/upskill-14/writable.txt
chmod 444 /tmp/upskill-14/writable.txt

# File 5: script.sh - should become executable
echo "#!/bin/bash
echo hello" > /tmp/upskill-14/script.sh
chmod 644 /tmp/upskill-14/script.sh

# File 6: group-access.txt - should have group read access
echo "group data" > /tmp/upskill-14/group-access.txt
chmod 600 /tmp/upskill-14/group-access.txt
chgrp developers /tmp/upskill-14/group-access.txt 2>/dev/null || true

# File 7: data.log - should be readable and writable by owner, readable by group
echo "log entry" > /tmp/upskill-14/data.log
chmod 600 /tmp/upskill-14/data.log
'
