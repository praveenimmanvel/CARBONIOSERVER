#!/usr/bin/env bash
set -euo pipefail
locale | grep LANG=
python3 --version
perl -v | head -n 2
echo "$(hostname -I) $(hostname -f)"
cat /etc/hosts
