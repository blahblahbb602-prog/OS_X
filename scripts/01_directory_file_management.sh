#!/usr/bin/env bash
# 4.1 Main dir + 3 subdirs, sample files, copy/move, tree, delete one test file.
DIR="${1:-$HOME/OS_Project_Simple}"        # $1 or default absolute path
mkdir -p "$DIR/documents" "$DIR/data" "$DIR/backup"   # -p: ok if already exists
echo "Linux is an operating system" > "$DIR/documents/notes.txt"
printf '10\nLinux\n20\nLinux\n30\nUbuntu\n' > "$DIR/data/numbers.txt"
echo "copy me" > "$DIR/documents/to_copy.txt"
cp "$DIR/documents/to_copy.txt" "$DIR/data/copy.txt" && echo "copied"
mv "$DIR/data/copy.txt" "$DIR/data/renamed.txt" && echo "renamed"
echo "test file" > "$DIR/data/delete_me.txt"
rm -f "$DIR/data/delete_me.txt"            # only this designated test file
(cd "$DIR" && ls -l ./documents)           # relative path demo (subshell)
ls -R "$DIR"                               # show structure (absolute path)
[ -d "$DIR/documents" ] && echo "OK: $DIR ready" || { echo "ERROR: failed" >&2; exit 1; }
