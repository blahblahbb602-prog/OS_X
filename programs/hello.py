#!/usr/bin/env python3
# Python (interpreted): python3 hello.py [name]
import sys
name = sys.argv[1] if len(sys.argv) > 1 else "student"
print("Hello from Python,", name)
total = 0
for i in range(1, 6):
    total += i
    print(i, total)
print("Python OK")
