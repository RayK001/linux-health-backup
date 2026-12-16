# linux-health-backup
A simple Bash tool that checks Linux server health and creates automatic folder backups

# FILE PREPARATIONS

At first, I Created a new repository. 

Open the terminal and used git clone to clone the same repository on my desktop.

Also, created a file health_check.sh using touch health_check.sh on my terminal

Then, opened VS-Code to navigate and see the project well

<img width="725" height="175" alt="Screenshot 2026-12-16 at 13 48 08" src="https://github.com/user-attachments/assets/2dd1912b-1a6a-4233-a878-92b36dca3329" />

<img width="723" height="54" alt="Screenshot 2026-12-16 at 13 49 15" src="https://github.com/user-attachments/assets/c847a010-474a-4761-9dcb-e81788e49c63" />

## The Header & Settings

Here I just prepare the basic Settings(Variables) before the actual checks starts.

### Script Header and Default Settings

`health_check.sh` starts with Bash safety options (`set -euo pipefail`) so errors stop the script early instead of going unnoticed.

Here is how everthing is defined. 
- `LOG_FILE` — where log entries are saved (defaults to `$HOME/logs/health_check.log`)
- `DISK_WARN_PCT` — disk usage percentage that triggers a `WARN` (default: `80`)
- `DISK_FAIL_PCT` — disk usage percentage that triggers a `FAIL` (default: `90`)
- `SERVICES` — list of services to check (default: `"ssh"` and `"cron"`)

## What i learned
`!/usr/bin/env` bash tells Linux which shell to use so Bash features work reliably

How `set -euo pipefail` acts as safety guardrails so failed commands, unset variables, or broken pipelines do not silently pass

using warning (WARN) and failure (FAIL) thresholds (80% and 90%) helps distinguish an early heads-up from a critical problem

storing service names like ssh and cron in an array (SERVICES) makes checking multiple services cleaner and easier to expand later

### Log Directory and Helper Functions

Before running checks, `health_check.sh` creates the log folder if it does not exist (`mkdir -p`) and sets up two helper functions:
- `timestamp` — formats the current time in UTC for each log line
- `log_line` — prints status lines (`OK`, `WARN`, `FAIL`) on screen and appends them to the log file

## What i learned

- How `mkdir -p` creates missing log folders safely before writing log entries.
- How helper functions (`timestamp`, `log_line`) and `local` variables keep script logic organized and avoid variable clashes.
- How `printf` with `tee -a` prints live status updates while appending history to the log file.
- How `git pull` resolves `fetch first` push rejections and why staging with `git add` is required before `git commit`.

