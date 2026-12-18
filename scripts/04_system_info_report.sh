#!/usr/bin/env bash
# 4.4 System information report -> system_report.txt
{
  echo "== date ==";       date
  echo "== whoami ==";     whoami
  echo "== hostname ==";   hostname
  echo "== pwd ==";        pwd
  echo "== disk ==";       df -h
  echo "== memory ==";     free -h
  echo "== processes ==";  ps aux | head -n 20
} | tee system_report.txt
[ -s system_report.txt ] && echo "OK: report saved" || exit 1
