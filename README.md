# Operating Systems Project (Simple Version)

**Team:** Ahmed Ehab (224101673) · Mario Moheb Jaqub (224101675)
**Course:** Operating Systems — Linux System Administration, Automation, and Development Environment

## Structure

```
scripts/    01 directories/files · 02 search/text · 03 permissions/users
            04 system info · 05 backup · 06 menu
programs/   hello.py · main.c · main.cpp · Main.java · script.sh · run_all.sh
screenshots/ terminal evidence from Ubuntu
REPORT.md   final report (short)
```

## Setup (Ubuntu, once)

```bash
sudo apt update
sudo apt install -y python3 gcc g++ default-jdk git tree
```

## Run

```bash
chmod +x scripts/*.sh programs/*.sh
bash scripts/01_directory_file_management.sh
bash scripts/02_search_text_processing.sh
bash scripts/03_permissions_user_group.sh
bash scripts/04_system_info_report.sh
mkdir -p data_to_backup && echo "important file" > data_to_backup/file1.txt
bash scripts/05_backup_restore.sh ./data_to_backup
bash scripts/06_menu_driven.sh
cd programs && bash run_all.sh && cd ..
```

## Git idea (details in REPORT.md)

`init → add → commit → log`, edit + `git diff`, branch + merge,
create and resolve a merge conflict, push/pull/clone over SSH.
Added line for diff demo.
Branch demo line.
