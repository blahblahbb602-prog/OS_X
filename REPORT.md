# Operating Systems – Project (Simple Version)

| Item | Details |
|---|---|
| Course | Operating Systems |
| Team members | Ahmed Ehab — 224101673 <br> Mario Moheb Jaqub — 224101675 |
| Submission date | 18 December 2026 |
| Environment | Ubuntu 26.04.1 LTS in VirtualBox (`lsb_release -a`) |
| GitHub repository | https://github.com/blahblahbb602-prog/OS_X |

## 1. Overview

Short practical project: Bash scripts for Linux administration, small
programs in Python/C/C++/Java/Bash run from the terminal, and Git/GitHub
for version control. Each script is intentionally short.

## 2. Subproject 1 — Bash scripts

| Script | What it does | Key commands |
|---|---|---|
| `01_directory_file_management.sh` | Main dir + 3 subdirs, sample files, copy, rename, show structure, delete one test file. `mkdir -p` = ok if exists; default absolute path `$HOME/OS_X`, relative demo in a subshell, functions not needed. | `mkdir -p`, `cp`, `mv`, `rm -f`, `ls -R` |
| `02_search_text_processing.sh` | Finds `.txt` files, greps a word, counts matches, shows head/tail, word-count pipeline, saves `search_report.txt` | `find`, `grep -rn -i`, `head`, `tail`, `wc -l`, `sort`, `uniq -c`, `tee` |
| `03_permissions_user_group.sh` | Creates test files, changes permissions, shows `ls -l`, prints user/group info. Admin commands are printed, not run without root permission. | `chmod 644/755/750`, `whoami`, `id`, `groups`, `who` |
| `04_system_info_report.sh` | System report saved to `system_report.txt` | `date`, `whoami`, `hostname`, `pwd`, `df -h`, `free -h`, `ps aux` |
| `05_backup_restore.sh` | Date-stamped `tar` backup, lists archive, restores to a separate folder. Missing source → error + exit 1. | `tar -czf`, `tar -tzf`, `tar -xzf`, `date` |
| `06_menu_driven.sh` | Menu calling scripts 01–05, plus guarded delete (type `y`). Also works with arguments: `sysinfo`, `search WORD`. Invalid input gets a message, loop continues. | functions, `while`, `case`, `read`, `$?` checks |

![Script 01](screenshots/01.png)

![Script 02](screenshots/02.png)

![Script 03](screenshots/03.png)

![Script 04](screenshots/04.png)

![Script 05](screenshots/05.png)

![Script 06 menu](screenshots/06_menu.png)

## 3. Subproject 2 — Programs

| Language | Type | Run command |
|---|---|---|
| Python `hello.py` | Interpreted (`python3`) | `python3 hello.py` |
| C `main.c` | Compiled (`gcc`) | `gcc main.c -o c_program && ./c_program` |
| C++ `main.cpp` | Compiled (`g++`) | `g++ main.cpp -o cpp_program && ./cpp_program` |
| Java `Main.java` | Bytecode + JVM (`javac`/`java`) | `javac Main.java && java Main` |
| Bash `script.sh` | Interpreted (`bash`) | `bash script.sh` |

Interpreted languages run directly; compiled languages first translate
source into an executable. Java compiles to bytecode which the JVM runs.
`run_all.sh` runs all five.

![All programs](screenshots/programs.png)

## 4. Git and GitHub

- Configured identity, `git init -b main`, `git add`, `git commit`, `git log`.
  Working directory → staging area (`git add`) → commit history (`git log`).
- Edited `README.md`, checked with `git status`/`git diff`, committed.
- Branch `demo-branch`: committed on the branch, merged back into `main`
  (fast-forward, no conflict).
- Conflict: `conflict_demo.txt` changed on the same line in two branches.
  Git showed `<<<<<<< ======= >>>>>>>` markers. Resolved by editing the file
  to the final text, `git add`, and committing to complete the merge.
- GitHub over SSH (public key added to the account, no tokens in files):
  `git push -u origin main`, `git pull` (already up to date), and a clone
  test into a clean folder with identical `git log`.

![Git history graph](screenshots/git_log.png)

## 5. Conclusion

We covered the brief exactly: file and permission management, searching
text, system reporting, backup/restore, a menu script, programs in five
languages, and Git branching/merging with a resolved conflict. Keeping
each script short made the logic easy to explain and test. A possible
improvement is adding automated tests for each script.

## AI-use declaration (mandatory)

| Item | Team response |
|---|---|
| Did you use any LLM or AI tool? | Yes |
| Tools used | OpenCode (Muse Ember 1.1 Free) |
| Did an AI tool generate code/content? | Yes — simplified first drafts of the scripts, programs and this report |
| Did the team review, test and modify it? | Yes — all scripts/programs were run and verified on Ubuntu in VirtualBox; GitHub/SSH steps were performed by the team on their own account |

Detailed record: OpenCode was used to shorten the original project to
minimal scripts and draft this report; transcript available on request.

| Student name | Student ID | Signature | Date |
|---|---|---|---|
| Ahmed Ehab | 224101673 | | 18 December 2026 |
| Mario Moheb Jaqub | 224101675 | | 18 December 2026 |
