# 06 - Editing config files

This lab shows you how to edit text configuration files and understand what happens when you make changes.

## Part 1: Practice Discarding Changes

Tasks:
* Use ubuntu-01.
* Open `/tmp/upskill-06/test.conf` with an editor (`nano` or `vim`).
* Add a line that says `test=true` to the file.
* **DO NOT SAVE** - exit the editor without saving changes (in `nano`: Ctrl+X then press 'n'; in `vim`: press Escape then `:q!` and Enter).
* Verify that the file still has its original content by viewing it with `cat`.

## Part 2: Making Real Changes to Config Files

Tasks:
* Open `/tmp/upskill-06/app.conf` with an editor such as `nano` or `vim`.
* Change `enabled=false` to `enabled=true`.
* **This time SAVE the changes** (in `nano`: Ctrl+X then 'y'; in `vim`: Escape then `:wq` and Enter).
* Add a new line: `owner=linux-lab`.
* Save the changes again.

## Part 3: Multiple File Editing

Tasks:
* Open `/tmp/upskill-06/db.conf` with an editor.
* Add the line `database=active`.
* Save the file.
* Now open `/tmp/upskill-06/cache.conf` and add the line `cache_enabled=yes`.
* Save the cache file.
* Verify both files by viewing them with `cat` - you should see your changes in both.
