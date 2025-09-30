#!/bin/bash
# Ubuntu system cleanup script

echo "=== Cleaning APT cache and unused packages ==="
sudo apt autoremove -y
sudo apt autoclean -y
sudo apt clean -y

echo "=== Cleaning journal logs (keep last 7 days) ==="
sudo journalctl --vacuum-time=7d

echo "=== Cleaning old Snap revisions ==="
snap list --all | awk '/disabled/{print $1, $2}' | \
while read snapname revision; do
    sudo snap remove "$snapname" --revision="$revision"
done

echo "=== Cleaning thumbnail cache ==="
rm -rf ~/.cache/thumbnails/*

echo "=== Cleanup complete! ==="

