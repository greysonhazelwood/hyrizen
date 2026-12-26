#!/usr/bin/env bash
set -Eeuo pipefail
cd "$(dirname "$0")"
[[ $EUID -eq 0 ]] || { echo "Run with: sudo bash build.sh" >&2; exit 1; }
command -v lb >/dev/null || { echo "Install live-build first (see README)" >&2; exit 1; }
chmod +x auto/config config/hooks/normal/*.chroot config/includes.chroot/usr/local/bin/*
lb clean --purge
lb config
lb build 2>&1 | tee build.log
mkdir -p build
shopt -s nullglob
isos=( ./*.iso )
((${#isos[@]})) || { echo "No ISO produced; see build.log" >&2; exit 1; }
mv -- "${isos[@]}" build/
ls -lh build/*.iso
