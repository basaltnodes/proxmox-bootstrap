packer {
  required_plugins {
    proxmox = { source = "github.com/hashicorp/proxmox", version = ">= 1.1.0" }
  }
}

variable "pve_url"  { type = string }
variable "pve_node" { type = string default = "pve1" }

source "proxmox-iso" "base" {
  proxmox_url              = var.pve_url
  node                     = var.pve_node
  iso_file                 = "local:iso/debian-12-netinst.iso"
  ssh_username             = "ops"
  memory                   = 8192
  cores                    = 8
  scsi_controller          = "virtio-scsi-pci"
  disks { type = "scsi" disk_size = "512G" storage_pool = "local-zfs" }
  network_adapters { bridge = "vmbr0" model = "virtio" }
  cloud_init               = true
  cloud_init_storage_pool  = "local-zfs"
  boot_command = [
    "<esc><wait>auto url=http://{{ .HTTPIP }}:{{ .HTTPPort }}/preseed.cfg<enter>"
  ]
  http_directory = "http"
}

build {
  sources = ["source.proxmox-iso.base"]
  provisioner "shell" { script = "scripts/install.sh" }
}
