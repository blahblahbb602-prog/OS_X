#!/usr/bin/env bash
# Builds and runs all five programs. Needs: python3 gcc g++ javac java
cd "$(dirname "$0")" || exit 1
python3 hello.py
gcc main.c -o c_program && ./c_program
g++ main.cpp -o cpp_program && ./cpp_program
javac Main.java && java Main
bash script.sh
echo "ALL PROGRAMS OK"
