#!/usr/bin/env bash
# 4.6 Menu script. Args: ./06_menu_driven.sh sysinfo | search WORD
S="$(dirname "$0")"                      # folder containing the scripts
run() { bash "$S/$1"; }                  # function: run a script by name
case "${1:-}" in                        # non-interactive mode if arg given
  sysinfo) run 04_system_info_report.sh; exit $? ;;
  search)  bash "$S/02_search_text_processing.sh" "" "${2:-Linux}"; exit $? ;;
esac
while true; do                          # menu loop
  echo "1) folders  2) search  3) permissions  4) system info  5) backup  6) delete test file  0) quit"
  read -p "choice: " c
  case "$c" in
    1) run 01_directory_file_management.sh ;;
    2) run 02_search_text_processing.sh ;;
    3) run 03_permissions_user_group.sh ;;
    4) run 04_system_info_report.sh ;;
    5) run 05_backup_restore.sh ;;
    6) read -p "file to delete: " f; read -p "type y to confirm: " a
       [ "$a" = y ] && rm -f -- "$f" && echo "deleted: $f" || echo "cancelled" ;;
    0) echo "bye"; exit 0 ;;
    *) echo "Invalid choice: $c" ;;
  esac
done
