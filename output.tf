output "vm_id" {
  description = "ID de la VM Proxmox"
  value       = proxmox_virtual_environment_vm.ubuntu_vm.vm_id
}

output "vm_name" {
  description = "Nom de la VM"
  value       = proxmox_virtual_environment_vm.ubuntu_vm.name
}

output "vm_ipv4_address" {
  description = "Adresse IP de la VM (via QEMU guest agent)"
  value       = proxmox_virtual_environment_vm.ubuntu_vm.ipv4_addresses
}

output "ssh_command" {
  description = "Commande SSH pour se connecter"
  value = "ssh -p ${local.ssh_port} ${local.ssh_user}@<IP_VM>"
}
