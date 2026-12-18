#!/usr/bin/env bash
# 4.2 find/grep/head/tail/sort/uniq/wc, count matches, save report.
DIR="${1:-$HOME/OS_Project_Simple}"
WORD="${2:-Linux}"
[ -d "$DIR" ] || { echo "ERROR: $DIR not found - run script 01 first" >&2; exit 1; }
{
  echo "== .txt files (find) ==";     find "$DIR" -name "*.txt" | sort
  echo "== grep $WORD ==";            grep -rn -i --include="*.txt" -- "$WORD" "$DIR" || echo "(no matches)"
  echo "matching lines: $(grep -r -i --include="*.txt" -- "$WORD" "$DIR" | wc -l)"
  echo "matching files: $(find "$DIR" -name "*.txt" | wc -l)"
  F=$(find "$DIR" -name "*.txt" | sort | head -n 1)
  echo "== head/tail/wc: $F ==";      head -n 2 "$F"; tail -n 2 "$F"; wc "$F"
  echo "== word count (sort|uniq -c) =="
  cat "$DIR/documents/notes.txt" "$DIR/data/numbers.txt" | tr ' ' '\n' | sort | uniq -c | sort -nr
} | tee search_report.txt
[ -s search_report.txt ] && echo "OK: report saved" || exit 1
