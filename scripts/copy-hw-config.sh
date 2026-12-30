#!/bin/sh
# Copy the running system's hardware scan into the repo.
# Usage: copy-hw-config.sh [hostname]   (defaults to this machine's hostname)
host="${1:-$(hostname)}"
dest="./hosts/$host"
mkdir -p "$dest"
cat /etc/nixos/hardware-configuration.nix > "$dest/hardware-configuration.nix"
echo "hardware-configuration.nix copied to $dest!"