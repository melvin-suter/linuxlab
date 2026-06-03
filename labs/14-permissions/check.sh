#!/bin/bash

# Part 1: Check readable-only.txt is now readable
readable_mode=$(docker exec lab-ubuntu-01 stat -c '%a' /tmp/upskill-14/readable-only.txt 2>/dev/null | tr -d '\n\r')
if [[ ! "$readable_mode" =~ ^[4-7] ]]; then
    echo "FAIL: readable-only.txt is not readable by owner"
    exit 1
fi
echo "OK:   readable-only.txt is readable"

# Part 1: Check writable.txt is now writable
writable_mode=$(docker exec lab-ubuntu-01 stat -c '%a' /tmp/upskill-14/writable.txt 2>/dev/null | tr -d '\n\r')
if [[ ! "$writable_mode" =~ ^[6-7] ]]; then
    echo "FAIL: writable.txt is not writable by owner"
    exit 1
fi
echo "OK:   writable.txt is writable"

# Part 1: Check permissions documentation exists
if ! docker exec lab-ubuntu-01 bash -c 'test -f /tmp/upskill-14/permissions-part1.txt'; then
    echo "FAIL: permissions-part1.txt does not exist"
    exit 1
fi
echo "OK:   permissions-part1.txt documented"

# Part 2: Check script.sh is now executable
script_mode=$(docker exec lab-ubuntu-01 stat -c '%a' /tmp/upskill-14/script.sh 2>/dev/null | tr -d '\n\r')
if [[ ! "$script_mode" =~ [1357]$ ]]; then
    echo "FAIL: script.sh is not executable by owner"
    exit 1
fi
echo "OK:   script.sh is executable"

# Part 2: Check chmod command documentation
if ! docker exec lab-ubuntu-01 bash -c 'test -f /tmp/upskill-14/script-chmod-command.txt && grep -q "chmod" /tmp/upskill-14/script-chmod-command.txt'; then
    echo "FAIL: script-chmod-command.txt missing or does not document chmod"
    exit 1
fi
echo "OK:   chmod command documented"

# Part 3: Check secret.txt permissions (640) and group
secret_mode=$(docker exec lab-ubuntu-01 stat -c '%a' /tmp/upskill-14/secret.txt 2>/dev/null | tr -d '\n\r')
secret_group=$(docker exec lab-ubuntu-01 stat -c '%G' /tmp/upskill-14/secret.txt 2>/dev/null | tr -d '\n\r')
if [[ "$secret_mode" != "640" && "$secret_group" != "analysts" ]]; then
    echo "FAIL: secret.txt must be group analysts with mode 640 (got mode $secret_mode, group $secret_group)"
    exit 1
fi
echo "OK:   secret.txt permissions and group set"

# Part 3: Check public.txt is world-readable (644)
public_mode=$(docker exec lab-ubuntu-01 stat -c '%a' /tmp/upskill-14/public.txt 2>/dev/null | tr -d '\n\r')
if [[ "$public_mode" != "644" ]]; then
    echo "FAIL: public.txt should be 644"
    exit 1
fi
echo "OK:   public.txt is world-readable"

# Part 3: Check group-access.txt is readable by group
group_mode=$(docker exec lab-ubuntu-01 stat -c '%a' /tmp/upskill-14/group-access.txt 2>/dev/null | tr -d '\n\r')
if [[ ! "$group_mode" =~ ^[6-7][4-7] ]]; then
    echo "FAIL: group-access.txt should have group read permission"
    exit 1
fi
echo "OK:   group-access.txt has group read permissions"

# Part 3: Check permissions documentation
if ! docker exec lab-ubuntu-01 bash -c 'test -f /tmp/upskill-14/permissions-part3.txt'; then
    echo "FAIL: permissions-part3.txt does not exist"
    exit 1
fi
echo "OK:   permissions-part3.txt documented"

# Part 4: Check data.log permissions
data_mode=$(docker exec lab-ubuntu-01 stat -c '%a' /tmp/upskill-14/data.log 2>/dev/null | tr -d '\n\r')
if [[ ! "$data_mode" =~ ^[6-7][4-6] ]]; then
    echo "FAIL: data.log should have owner read/write and group read"
    exit 1
fi
echo "OK:   data.log has correct permissions"

# Part 4: Check why-permissions.txt exists and has content
if ! docker exec lab-ubuntu-01 bash -c 'test -f /tmp/upskill-14/why-permissions.txt && [ $(wc -l < /tmp/upskill-14/why-permissions.txt) -gt 0 ]'; then
    echo "FAIL: why-permissions.txt missing or empty"
    exit 1
fi
echo "OK:   why-permissions.txt explains permission importance"

# Part 4: Check permission-meanings.txt
if ! docker exec lab-ubuntu-01 bash -c 'test -f /tmp/upskill-14/permission-meanings.txt && grep -qE "read|write|execute" /tmp/upskill-14/permission-meanings.txt'; then
    echo "FAIL: permission-meanings.txt missing or incomplete"
    exit 1
fi
echo "OK:   permission-meanings.txt explains r/w/x"

# Part 5: Check chmod notation comparison
if ! docker exec lab-ubuntu-01 bash -c 'test -f /tmp/upskill-14/chmod-notation.txt'; then
    echo "FAIL: chmod-notation.txt does not exist"
    exit 1
fi
echo "OK:   chmod-notation.txt exists"
