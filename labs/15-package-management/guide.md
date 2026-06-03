# 15 - Package management

Different Linux distributions use different package managers. This lab shows you how to manage software packages using apt (Debian/Ubuntu), dnf (RHEL/AlmaLinux/Fedora), and zypper (SUSE/openSUSE).

## Understanding Package Managers

A **package manager** is a tool that:
- Installs software packages
- Removes packages
- Updates packages to new versions
- Manages dependencies (other packages required by a package)
- Searches for available packages
- Queries information about installed packages

The three major package managers you'll use:
- **apt** - Debian/Ubuntu (uses `.deb` packages)
- **dnf** - RedHat/AlmaLinux/Fedora (uses `.rpm` packages)
- **zypper** - SUSE/openSUSE (uses `.rpm` packages)

## Part 1: Searching for Packages (ubuntu-01)

Tasks:
* Use ubuntu-01 container.
* Search for packages containing "curl" using `apt search curl`.
* How many packages are available? Save the count to `/tmp/upskill-15/ubuntu-curl-search.txt`.
* Also search for "httpd" - describe what you find in `/tmp/upskill-15/ubuntu-httpd-search.txt`.
  - Hint: httpd is RedHat's web server name; what's the Ubuntu equivalent?
* Search for "nginx" - save the description of the main nginx package to `/tmp/upskill-15/ubuntu-nginx-description.txt`.

## Part 2: Installing and Removing Packages (ubuntu-01)

Tasks:
* Install `vim` package on ubuntu-01 with `apt install -y vim` (the `-y` flag skips the confirmation).
* After installation, run `vim --version` and save the output to `/tmp/upskill-15/ubuntu-vim-installed.txt`.
* Now remove vim with `apt remove -y vim`.
* Verify it's removed by saving the error message from `vim --version` to `/tmp/upskill-15/ubuntu-vim-removed.txt`.
* Install `git` and `curl` together with a single command: `apt install -y git curl`.
* Save the list of installed packages using `apt list --installed | grep -E "git|curl"` to `/tmp/upskill-15/ubuntu-git-curl-installed.txt`.

## Part 3: Package Information and Updates (ubuntu-01)

Tasks:
* Get information about the `python3` package using `apt show python3`.
* Save relevant information (name, version, description) to `/tmp/upskill-15/ubuntu-python3-info.txt`.
* Run `apt update` to fetch the latest package list from repositories.
* Document what `apt update` does vs `apt upgrade` in `/tmp/upskill-15/ubuntu-update-vs-upgrade.txt`.
* Check how many packages can be upgraded: `sudo apt list --upgradable | wc -l`. 
* Save this number to `/tmp/upskill-15/ubuntu-upgradable-count.txt`.

## Part 4: Package Management on AlmaLinux (alma-01)

Tasks:
* Switch to alma-01 container (uses `dnf`).
* Search for packages: `dnf search vim`.
* Save the search results to `/tmp/upskill-15/alma-vim-search.txt`.
* Compare the search output format with `apt search` - what's different? Document in `/tmp/upskill-15/dnf-vs-apt-search.txt`.
* Install `vim-common`: `dnf install -y vim-common`.
* Get package information: `dnf info vim-common` and save to `/tmp/upskill-15/alma-vim-info.txt`.
* List all installed packages: run `dnf list installed | wc -l` and save the count to `/tmp/upskill-15/alma-installed-count.txt`.

## Part 5: Package Management on SUSE (suse-01)

Tasks:
* Switch to suse-01 container (uses `zypper`).
* Search for packages: `zypper search vim`.
* Save search results to `/tmp/upskill-15/suse-vim-search.txt`.
* Compare all three package managers: apt, dnf, and zypper. 
* Document the search command syntax differences in `/tmp/upskill-15/package-manager-comparison.txt`.
* Install `gitk` (git GUI): `zypper install -y gitk`.
* If it succeeds, save "INSTALLED" to `/tmp/upskill-15/suse-gitk-status.txt`. If it fails (not available), save "NOT_AVAILABLE" instead.

## Part 6: Understanding Repository Configuration

Tasks:
* On ubuntu-01: Add a repository would normally require `add-apt-repository`, but instead:
  - List current repositories: `cat /etc/apt/sources.list`
  - Count how many repository lines exist: `grep -v "^#" /etc/apt/sources.list | grep -v "^$" | wc -l`
  - Save the count to `/tmp/upskill-15/ubuntu-repo-count.txt`
* On alma-01: Check what repositories are configured:
  - `dnf repolist` to list enabled repositories
  - Count them and save to `/tmp/upskill-15/alma-repo-count.txt`
* On suse-01: Check zypper repositories:
  - `zypper lr` to list repositories
  - Save output to `/tmp/upskill-15/suse-repos.txt`

## Part 7: Understanding Dependencies

Tasks:
* On ubuntu-01: Install a complex package with dependencies: `apt install -y build-essential`.
* How many packages does it install? Run `apt list --installed | grep -c essential\|build` and save to `/tmp/upskill-15/ubuntu-build-essential-deps.txt`.
* Try to understand why so many packages were installed - they are dependencies!
* Document your understanding in `/tmp/upskill-15/why-dependencies.txt` (why do packages have dependencies?).

## Part 8: Hands-On Challenge

Tasks:
* Install and verify the same tool across **all three distributions**. Choose one of:
  - `curl` (web downloader)
  - `git` (version control)
  - `wget` (web downloader)
  
* Install it on ubuntu-01, alma-01, and suse-01.
* Run the tool's version check on each: `curl --version`, `git --version`, or `wget --version`.
* Save the version outputs from all three to:
  - `/tmp/upskill-15/ubuntu-tool-version.txt`
  - `/tmp/upskill-15/alma-tool-version.txt`
  - `/tmp/upskill-15/suse-tool-version.txt`
* Compare the versions - are they the same or different? Why? Save to `/tmp/upskill-15/version-comparison.txt`.
