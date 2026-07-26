# proxmox-bootstrap

Packer + cloud-init bring-up for bare-metal validator hosts. Builds a Proxmox VE
node with hardened SSH, nftables defaults and a ZFS dataset layout sized for
archive nodes.

## Flow

1. `packer build pve-base.pkr.hcl` — base image, unattended
2. `cloud-init/` — user, keys, NTP, sysctl baseline for CometBFT workloads
3. `ansible/site.yml` — final hardening pass

Everything is idempotent; `make destroy` tears a node back down.

### Layout

```
pve/            packer templates
cloud-init/     seed files
ansible/        post-install roles (ssh, nftables, zfs, node_exporter)
scripts/        day-2 helpers
```

ZFS layout follows the snapshot repo conventions: separate datasets for
`state`, `data` and `snapshots` so prunes never touch consensus state.
