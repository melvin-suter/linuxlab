# 14 - Permissions

File permissions control who can read, write, and execute files. This lab shows you how to understand and modify permissions.

## Understanding File Permissions

Before starting, read about Linux file permissions. Key concepts:
- **Read (r)** - permission value 4
- **Write (w)** - permission value 2
- **Execute (x)** - permission value 1
- **Owner, Group, Others** - the three levels of permissions

You can use `chmod` to change permissions and `chown`/`chgrp` to change ownership.

Try `ls -l` to see permissions in detail. For example: `drwxr-xr-x` means:
- `d` = directory
- `rwx` (7) = owner permissions
- `r-x` (5) = group permissions
- `r-x` (5) = other permissions

## Part 1: Making Files Readable and Writable

Tasks:
* Use ubuntu-01.
* Check what permissions `readable-only.txt` has with `stat /tmp/upskill-14/readable-only.txt`. It should be unreadable (000).
* Make it readable by the owner. What single octal digit should you add? (Hint: Google "chmod and octal permissions" if unsure)
* Verify with `stat` or `ls -l`.
* Now make `writable.txt` writable by the owner. Its current permissions are 444 (read-only).
* After changes, verify both files have the correct permissions in `/tmp/upskill-14/permissions-part1.txt`.

## Part 2: Executable Files and Scripts

Tasks:
* Look at `script.sh` - it currently has 644 permissions (not executable).
* Make it executable by the owner using `chmod`.
* Verify the permission changed to 755 (or similar).
* Document how you changed it in `/tmp/upskill-14/script-chmod-command.txt` (what exact command did you run?).

## Part 3: Understanding Group and Other Permissions

Tasks:
* Change `secret.txt` to belong to group `analysts` and set permissions to 640.
  - This means: owner can read/write (6), group can read (4), others have no access (0)
* Verify the changes with `stat /tmp/upskill-14/secret.txt`.
* Change `public.txt` permissions to 644 (make it world-readable).
* Change `group-access.txt` to have group read permissions (640 permissions) while keeping group as `developers`.
* Verify all three files and document the final permissions in `/tmp/upskill-14/permissions-part3.txt` (use `ls -l` output).

## Part 4: Practical Permission Scenarios

Tasks:
* A log file `data.log` should be readable and writable by the owner, but readable by the group. What permissions is that? (Hint: 640 or 660). Set it.
* Google: "Why do we need different permissions for owner, group, and others?" Write a brief answer in `/tmp/upskill-14/why-permissions.txt`.
* Create a text file with your own explanation of what each permission bit (r, w, x) means and save to `/tmp/upskill-14/permission-meanings.txt`.

## Part 5: Using octal vs symbolic notation

Tasks:
* Explain the difference between `chmod 755 /tmp/upskill-14/script.sh` and `chmod u+x /tmp/upskill-14/script.sh` in `/tmp/upskill-14/chmod-notation.txt`.
* What are the pros/cons of each notation?
