resource "proxmox_virtual_environment_vm" "ubuntu_vm" {
  name      = local.vm_name
  node_name = local.node
  vm_id     = local.vm_id

  tags     = ["ubuntu", "cloud-init", "tofu"]
  on_boot  = true
  started  = true

  agent {
    enabled = true # nécessite qemu-guest-agent dans la VM
  }

  cpu {
    cores = local.cores
    type  = "host" # performances natives, pas kvm64
  }

  memory {
    dedicated = local.memory_mb
  }

  # Disque principal cloné depuis l'image cloud
  disk {
    datastore_id = local.datastore
    file_id      = local.cloud_image_id
    interface    = "virtio0"
    size         = local.disk_size_gb
    discard      = "on"
    ssd          = true
    cache        = "writeback"
  }

  # Interface réseau VirtIO
  network_device {
    bridge = local.network_bridge
    model  = "virtio"
  }

  # Cloud-init
  initialization {
    datastore_id      = local.datastore
    user_data_file_id = proxmox_virtual_environment_file.user_data.id

    ip_config {
      ipv4 {
        address = local.ip_config
      }
    }
  }

  # Console série (utile pour debug sans VNC)
  serial_device {}

  operating_system {
    type = "l26" # Linux kernel 2.6+
  }

  # Attente que l'agent QEMU soit actif avant de sortir
  lifecycle {
    ignore_changes = [
      initialization[0].user_data_file_id,
    ]
  }

  depends_on = [
    proxmox_virtual_environment_file.user_data,
    proxmox_virtual_environment_file.network_data,
  ]
}
