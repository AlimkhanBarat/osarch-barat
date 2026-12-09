# Lab 8: Bandit 0–12, and my first bash script
Pair: Alone, Barat Alimkhan · Date: 9 December 2026

Environment: Ubuntu 26.04 VM in VMware Workstation, reached over SSH from Windows PowerShell. From the VM I connected to `bandit.labs.overthewire.org` on port 2220. Passwords were kept in `~/bandit-private.txt` (permissions 600), outside this folder. No password appears in this repository.

## Levels

| Level | Command | Reasoning |
|---|---|---|
| 0 → 1 | `ls -la`, then `cat readme` | The level goal says the password is in file called `readme` in home folder, and `ls -la` showed that file there, so `cat` prints its contents. |
| 1 → 2 | `cat ./-` | The goal says the password is in a file named `-`, but `cat -` reads standard input instead of a file, so I used the path `./-` to make `-` a file name. |
| 2 → 3 | `cat ./"--spaces in this filename--"` | The file name contains spaces and starts with `--`, so I quoted it to keep it as one argument and added `./` so `cat` does not read it as an option. |
| 3 → 4 | `cd inhere`, `ls -la`, `cat ./...Hiding-From-You` | The goal says the file is hidden in `inhere`, and plain `ls` showed nothing, so I used `ls -la` to list files whose names start with a dot and printed the one I found. |
| 4 → 5 | `cd inhere`, `file ./*`, `cat ./-file07` | The goal says only one file in `inhere` is human-readable, so I used `file` to check the data type of all ten files and printed the only one reported as ASCII text; `./` was needed because every name starts with `-`. |
| 5 → 6 | `find inhere -type f -size 1033c ! -executable`, then `cat inhere/maybehere07/.file2` | The goal gives three properties of the file (readable, 1033 bytes, not executable), so I used `find` with a test for each property to search all subfolders at once, and it returned one file. |
| 6 → 7 | `find / -type f -user bandit7 -group bandit6 -size 33c 2>/dev/null`, then `cat /var/lib/dpkg/info/bandit7.password` | The goal says the file is somewhere on the server with owner bandit7, group bandit6 and size 33 bytes, so I searched the whole file system from `/` with those tests and hid the "Permission denied" errors with `2>/dev/null`. |
| 7 → 8 | `grep millionth data.txt` | The goal says the password is next to the word "millionth" in a very large file, so I used `grep` to print only the line that contains that word. |
| 8 → 9 | `sort data.txt \| uniq -u` | The goal says the password is the only line that occurs once, and `uniq` only detects repeats on neighbouring lines, so I sorted the file first and then used `uniq -u` to keep only the line with no copies. |
| 9 → 10 | `strings data.txt \| grep '==='` | The file is mostly binary, so plain `grep` only reports "binary file matches"; I used `strings` to extract the readable text and `grep` to keep the lines with several `=` signs, as the goal described. |
| 10 → 11 | `base64 -d data.txt` | The goal says the file is base64-encoded, and `cat` showed one line of letters and digits ending with `=`, so I used `base64 -d` to decode it back to plain text. |
| 11 → 12 | `tr 'A-Za-z' 'N-ZA-Mn-za-m' < data.txt` | The goal says every letter was rotated by 13 positions (ROT13), so I used `tr` to map each letter 13 places further in the alphabet, which reverses the rotation. |
| 12 → 13 | `cd "$(mktemp -d)"`, `cp ~/data.txt .`, `xxd -r data.txt > data`, then `file` and the matching unpack command for each layer (`mv` + `gunzip`, `mv` + `bunzip2`, `tar xf`), ending with `cat data8` | The goal says the file is a hexdump of a file compressed many times and the home folder is read-only, so I worked in a temporary folder, used `xxd -r` to rebuild the binary file, and ran `file` after every step to see whether gzip, bzip2 or tar came next until it reported ASCII text. |

Layers in level 12, as reported by `file`: gzip → bzip2 → gzip → tar (`data5.bin`) → tar (`data6.bin`) → bzip2 → tar (`data8.bin`) → gzip → ASCII text.

## The script

`scripts/bandit.sh` connects me to any Bandit level. I call it with the level number: `./scripts/bandit.sh 5` connects as `bandit5`. SSH then asks for the password, so no password is stored in the script.

It replaces the command I typed at every single level, `ssh banditN@bandit.labs.overthewire.org -p 2220`, where only `N` changed. The script builds the user name from the argument and quotes every variable.

Why these three checks:
1. **Exactly one argument (`$# -ne 1`).** Without a level number the script cannot build a user name, so it prints a usage message to standard error and exits with code 1.
2. **Only digits (`[[ $level =~ ^[0-9]+$ ]]`).** A word like `abc` would build the user `banditabc`, which does not exist, so the script refuses it with exit code 2 before any network connection is made.
3. **Range 0–34.** The game only has levels 0 to 34, so a larger number is refused with exit code 3. `10#` makes a number such as `08` count as decimal 8.

Every refusal goes to standard error (`>&2`) with a non-zero exit code, because a refusal is an error. The script starts with `set -euo pipefail` and passes ShellCheck with no findings. I tested it against level 5 and level 12.

## What did not work the first time

After finding bandit3 password, I typd `ssh bandit3@bandit.labs.overthewire.org -p 2220` while I was stilll logged in as bandit2. The server answered "Connecting from/to localhost is blocked" and "Could not create directory '/home/bandit2/.ssh' (Permission denied)". That error taught me to check prompt before connecting: I was already on the Bandit server, so I first had to `exit` back to `barat@localhost` and connect from my own VM.

## Evidence
- [evidence/script-run-level-5.txt](evidence/script-run-level-5.txt): the script connecting as bandit5, with `whoami` printing `bandit5`
- [evidence/script-run-no-argument.txt](evidence/script-run-no-argument.txt): the refusal and its exit code (1)
- [evidence/shellcheck-clean.txt](evidence/shellcheck-clean.txt): ShellCheck with no findings (exit code 0)
