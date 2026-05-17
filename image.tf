# Télécharge l'image cloud Ubuntu 24.04 directement depuis Proxmox
resource "proxmox_virtual_environment_download_file" "ubuntu_cloud_image" {
  content_type = "iso"
  datastore_id = local.iso_datastore
  node_name    = local.node

  url       = "https://cloud-images.ubuntu.com/noble/current/noble-server-cloudimg-amd64.img"
  file_name = "noble-server-cloudimg-amd64.img"

  overwrite_unmanaged = true
}
