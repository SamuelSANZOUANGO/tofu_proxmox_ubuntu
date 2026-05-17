variable "proxmox_api_url" {
  description = "URL de l'API Proxmox (ex: https://192.168.11.100:8006/)"
  type        = string
  default     = "https://192.168.11.100:8006/"
}

variable "proxmox_api_token" {
  description = "Token API Proxmox (ex: user@pam!tokenid=xxxxxxxx)"
  type        = string
  sensitive   = true
}

variable "proxmox_ssh_user" {
  description = "User SSH pour accès direct au nœud Proxmox"
  type        = string
  default     = "root"
}

locals {
  node          = "pve"                    # nom du nœud Proxmox
  vm_name       = "ubuntu-lts"
  hostname      = "ubuntu-lts"
  timezone      = "Africa/Casablanca"
  ssh_port      = 22
  ssh_user      = "ubuntu"
  gh_user       = "your-github-username"  # pour import clé SSH depuis GitHub

  # Chemin vers l'image cloud Ubuntu 24.04 sur le nœud Proxmox
  # Télécharger : wget https://cloud-images.ubuntu.com/noble/current/noble-server-cloudimg-amd64.img
  cloud_image_id = proxmox_virtual_environment_download_file.ubuntu_cloud_image.id

  datastore     = "local-lvm"             # pool de stockage Proxmox
  iso_datastore = "local"                 # pour les ISOs / snippets cloud-init

  vm_id         = 200
  cores         = 2
  memory_mb     = 2048
  disk_size_gb  = 20
  network_bridge = "vmbr0"
  ip_config     = "ip=dhcp"              # ou "ip=192.168.11.x/24,gw=192.168.11.1"

  user_data = templatefile("${path.module}/templates/user-data.yml.tpl", {
    hostname  = local.hostname
    timezone  = local.timezone
    ssh_user  = local.ssh_user
    ssh_port  = local.ssh_port
    gh_user   = local.gh_user
  })

  network_data = templatefile("${path.module}/templates/network.yml.tpl", {})
}
