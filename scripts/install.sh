#!/usr/bin/env bash
set -euo pipefail
apt-get update
apt-get -y install qemu-guest-agent zfs-auto-snapshot
systemctl enable --now qemu-guest-agent
zfs create -p rpool/state || true
zfs create -p rpool/data || true
zfs set recordsize=16k rpool/state
zfs set compression=zstd rpool
