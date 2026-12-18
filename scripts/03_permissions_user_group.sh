#!/usr/bin/env bash
# 4.3 chmod demo + user/group info. Only touches ./test_permissions.
mkdir -p test_permissions/subdir
echo "test" > test_permissions/file.txt
printf '#!/bin/sh\necho hello from run.sh\n' > test_permissions/run.sh
chmod 644 test_permissions/file.txt    # rw-r--r-- normal file
chmod 755 test_permissions/run.sh      # rwxr-xr-x executable program
chmod 750 test_permissions/subdir      # rwxr-x--- private directory
ls -l test_permissions
bash test_permissions/run.sh
echo "Permissions: r=4(read) w=2(write) x=1(execute), order = owner/group/others"
echo "-- user info --"; whoami; id; groups; who | head -n 2
[ "$(id -u)" -eq 0 ] && echo "root: useradd allowed" || echo "not root: useradd NOT run (needs sudo permission)"
echo "Admin commands (with permission): sudo useradd -m testuser ; sudo groupadd students"
