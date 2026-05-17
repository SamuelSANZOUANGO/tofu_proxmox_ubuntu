terraform {
  required_version = ">= 1.6.0"

  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.66"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }

  # backend "consul" {
  #   address = "127.0.0.1:8500"
  #   scheme  = "http"
  # }
}

provider "proxmox" {
  endpoint = var.proxmox_api_url
  api_token = var.proxmox_api_token
  insecure  = true # mettre false si certificat TLS valide

  ssh {
    agent    = true
    username = var.proxmox_ssh_user
  }
}

resource "random_id" "vm_id" {
  byte_length = 4
}
