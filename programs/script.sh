#!/usr/bin/env bash
# Bash (interpreted): bash script.sh [name]
name="${1:-student}"
total=0
echo "Hello from Bash, $name"
for i in 1 2 3 4 5; do
  total=$((total + i))
  echo "$i $total"
done
echo "Bash OK"
