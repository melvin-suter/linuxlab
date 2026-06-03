#!/bin/bash

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
NC='\033[0m' # No Color

check_file_exists() {
    if ! docker exec lab-"$1" bash -c "test -f $2"; then
        return 1
    fi
    return 0
}

check_file_nonempty() {
    if ! docker exec lab-"$1" bash -c "[ -s $2 ]"; then
        return 1
    fi
    return 0
}

check_file_contains() {
    if ! docker exec lab-"$1" bash -c "grep -q \"$3\" $2"; then
        return 1
    fi
    return 0
}

# Part 1: Ubuntu search
if ! check_file_exists "ubuntu-01" "/tmp/upskill-15/ubuntu-curl-search.txt"; then
    echo "FAIL: ubuntu-curl-search.txt not created"
    exit 1
fi
if ! check_file_nonempty "ubuntu-01" "/tmp/upskill-15/ubuntu-curl-search.txt"; then
    echo "FAIL: ubuntu-curl-search.txt is empty"
    exit 1
fi
echo "OK:   Part 1 - ubuntu search for curl"

if ! check_file_exists "ubuntu-01" "/tmp/upskill-15/ubuntu-httpd-search.txt"; then
    echo "FAIL: ubuntu-httpd-search.txt not created"
    exit 1
fi
echo "OK:   Part 1 - ubuntu search for httpd"

if ! check_file_exists "ubuntu-01" "/tmp/upskill-15/ubuntu-nginx-description.txt"; then
    echo "FAIL: ubuntu-nginx-description.txt not created"
    exit 1
fi
echo "OK:   Part 1 - ubuntu nginx description saved"

# Part 2: Ubuntu install/remove
if ! check_file_exists "ubuntu-01" "/tmp/upskill-15/ubuntu-vim-installed.txt"; then
    echo "FAIL: ubuntu-vim-installed.txt not created"
    exit 1
fi
echo "OK:   Part 2 - vim installed and version saved"

if ! check_file_exists "ubuntu-01" "/tmp/upskill-15/ubuntu-vim-removed.txt"; then
    echo "FAIL: ubuntu-vim-removed.txt not created"
    exit 1
fi
echo "OK:   Part 2 - vim removed and error saved"

if ! check_file_exists "ubuntu-01" "/tmp/upskill-15/ubuntu-git-curl-installed.txt"; then
    echo "FAIL: ubuntu-git-curl-installed.txt not created"
    exit 1
fi
if ! check_file_contains "ubuntu-01" "/tmp/upskill-15/ubuntu-git-curl-installed.txt" "curl\|git"; then
    echo "FAIL: ubuntu-git-curl-installed.txt missing git or curl"
    exit 1
fi
echo "OK:   Part 2 - git and curl installed"

# Part 3: Ubuntu package info and updates
if ! check_file_exists "ubuntu-01" "/tmp/upskill-15/ubuntu-python3-info.txt"; then
    echo "FAIL: ubuntu-python3-info.txt not created"
    exit 1
fi
if ! check_file_contains "ubuntu-01" "/tmp/upskill-15/ubuntu-python3-info.txt" "Package\|Version\|python"; then
    echo "FAIL: ubuntu-python3-info.txt missing package info"
    exit 1
fi
echo "OK:   Part 3 - python3 package information saved"

if ! check_file_exists "ubuntu-01" "/tmp/upskill-15/ubuntu-update-vs-upgrade.txt"; then
    echo "FAIL: ubuntu-update-vs-upgrade.txt not created"
    exit 1
fi
echo "OK:   Part 3 - update vs upgrade documented"

if ! check_file_exists "ubuntu-01" "/tmp/upskill-15/ubuntu-upgradable-count.txt"; then
    echo "FAIL: ubuntu-upgradable-count.txt not created"
    exit 1
fi
echo "OK:   Part 3 - upgradable packages count saved"

# Part 4: AlmaLinux dnf (check if alma-01 exists)
if docker exec lab-alma-01 bash -c "true" 2>/dev/null; then
    if ! check_file_exists "alma-01" "/tmp/upskill-15/alma-vim-search.txt"; then
        echo "FAIL: alma-vim-search.txt not created"
        exit 1
    fi
    echo "OK:   Part 4 - AlmaLinux vim search"

    if ! check_file_exists "alma-01" "/tmp/upskill-15/dnf-vs-apt-search.txt"; then
        echo "FAIL: dnf-vs-apt-search.txt not created"
        exit 1
    fi
    echo "OK:   Part 4 - dnf vs apt comparison"

    if ! check_file_exists "alma-01" "/tmp/upskill-15/alma-vim-info.txt"; then
        echo "FAIL: alma-vim-info.txt not created"
        exit 1
    fi
    echo "OK:   Part 4 - AlmaLinux vim info saved"

    if ! check_file_exists "alma-01" "/tmp/upskill-15/alma-installed-count.txt"; then
        echo "FAIL: alma-installed-count.txt not created"
        exit 1
    fi
    echo "OK:   Part 4 - AlmaLinux installed packages count"
else
    echo "WARN: alma-01 container not available, skipping Part 4"
fi

# Part 5: SUSE zypper (check if suse-01 exists)
if docker exec lab-suse-01 bash -c "true" 2>/dev/null; then
    if ! check_file_exists "suse-01" "/tmp/upskill-15/suse-vim-search.txt"; then
        echo "FAIL: suse-vim-search.txt not created"
        exit 1
    fi
    echo "OK:   Part 5 - SUSE vim search"

    if ! check_file_exists "suse-01" "/tmp/upskill-15/package-manager-comparison.txt"; then
        echo "FAIL: package-manager-comparison.txt not created"
        exit 1
    fi
    echo "OK:   Part 5 - package manager comparison"

    if ! check_file_exists "suse-01" "/tmp/upskill-15/suse-gitk-status.txt"; then
        echo "FAIL: suse-gitk-status.txt not created"
        exit 1
    fi
    if ! check_file_contains "suse-01" "/tmp/upskill-15/suse-gitk-status.txt" "INSTALLED\|NOT_AVAILABLE"; then
        echo "FAIL: suse-gitk-status.txt must contain INSTALLED or NOT_AVAILABLE"
        exit 1
    fi
    echo "OK:   Part 5 - SUSE gitk install attempt documented"
else
    echo "WARN: suse-01 container not available, skipping Part 5"
fi

# Part 6: Repository configuration
if ! check_file_exists "ubuntu-01" "/tmp/upskill-15/ubuntu-repo-count.txt"; then
    echo "FAIL: ubuntu-repo-count.txt not created"
    exit 1
fi
echo "OK:   Part 6 - Ubuntu repository count"

if docker exec lab-alma-01 bash -c "true" 2>/dev/null; then
    if ! check_file_exists "alma-01" "/tmp/upskill-15/alma-repo-count.txt"; then
        echo "FAIL: alma-repo-count.txt not created"
        exit 1
    fi
    echo "OK:   Part 6 - AlmaLinux repository count"
fi

if docker exec lab-suse-01 bash -c "true" 2>/dev/null; then
    if ! check_file_exists "suse-01" "/tmp/upskill-15/suse-repos.txt"; then
        echo "FAIL: suse-repos.txt not created"
        exit 1
    fi
    echo "OK:   Part 6 - SUSE repository list"
fi

# Part 7: Dependencies
if ! check_file_exists "ubuntu-01" "/tmp/upskill-15/ubuntu-build-essential-deps.txt"; then
    echo "FAIL: ubuntu-build-essential-deps.txt not created"
    exit 1
fi
echo "OK:   Part 7 - build-essential dependencies count"

if ! check_file_exists "ubuntu-01" "/tmp/upskill-15/why-dependencies.txt"; then
    echo "FAIL: why-dependencies.txt not created"
    exit 1
fi
if ! check_file_nonempty "ubuntu-01" "/tmp/upskill-15/why-dependencies.txt"; then
    echo "FAIL: why-dependencies.txt is empty"
    exit 1
fi
echo "OK:   Part 7 - dependency explanation documented"

# Part 8: Cross-distro challenge
# Check Ubuntu version
if ! check_file_exists "ubuntu-01" "/tmp/upskill-15/ubuntu-tool-version.txt"; then
    echo "FAIL: ubuntu-tool-version.txt not created"
    exit 1
fi
if ! check_file_nonempty "ubuntu-01" "/tmp/upskill-15/ubuntu-tool-version.txt"; then
    echo "FAIL: ubuntu-tool-version.txt is empty"
    exit 1
fi
echo "OK:   Part 8 - Ubuntu tool version"

if docker exec lab-alma-01 bash -c "true" 2>/dev/null; then
    if ! check_file_exists "alma-01" "/tmp/upskill-15/alma-tool-version.txt"; then
        echo "FAIL: alma-tool-version.txt not created"
        exit 1
    fi
    if ! check_file_nonempty "alma-01" "/tmp/upskill-15/alma-tool-version.txt"; then
        echo "FAIL: alma-tool-version.txt is empty"
        exit 1
    fi
    echo "OK:   Part 8 - AlmaLinux tool version"
fi

if docker exec lab-suse-01 bash -c "true" 2>/dev/null; then
    if ! check_file_exists "suse-01" "/tmp/upskill-15/suse-tool-version.txt"; then
        echo "FAIL: suse-tool-version.txt not created"
        exit 1
    fi
    if ! check_file_nonempty "suse-01" "/tmp/upskill-15/suse-tool-version.txt"; then
        echo "FAIL: suse-tool-version.txt is empty"
        exit 1
    fi
    echo "OK:   Part 8 - SUSE tool version"
fi

if ! check_file_exists "ubuntu-01" "/tmp/upskill-15/version-comparison.txt"; then
    echo "FAIL: version-comparison.txt not created"
    exit 1
fi
echo "OK:   Part 8 - version comparison documented"

echo ""
echo "OK:   All package management tasks completed!"
