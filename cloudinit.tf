# Snippet user-data uploadé sur le nœud Proxmox
resource "proxmox_virtual_environment_file" "user_data" {
  content_type = "snippets"
  datastore_id = local.iso_datastore
  node_name    = local.node

  source_raw {
    data      = local.user_data
    file_name = "user-data-${local.hostname}.yml"
  }
}

# Snippet network-config uploadé sur le nœud Proxmox
resource "proxmox_virtual_environment_file" "network_data" {
  content_type = "snippets"
  datastore_id = local.iso_datastore
  node_name    = local.node

  source_raw {
    data      = local.network_data
    file_name = "network-data-${local.hostname}.yml"
  }
}
