#!/bin/bash

if docker exec lab-ubuntu-01 bash -c 'head -n1 /tmp/upskill-20/count-errors.sh | grep -qx "#!/bin/bash" && test -x /tmp/upskill-20/count-errors.sh && test "$(cat /tmp/upskill-20/error-count.txt 2>/dev/null | tr -d "[:space:]")" = "2"'; then
    echo "OK:   executable script counted errors"
else
    echo "FAIL: script missing shebang/executable bit or error count is wrong"
fi
