####################################################################################################
########## Author: SANZOUANGO NOAH Israel Samuel
########## Date: 17 may, 2026
###################################################################################################

# OpenTofu + Proxmox (bpg/proxmox) — Ubuntu 24.04

Provisionne une VM Ubuntu 24.04 cloud sur Proxmox via OpenTofu et le provider `bpg/proxmox`.

## Fonctionnalités

- Téléchargement automatique de l'image cloud Ubuntu 24.04
- Cloud-init : user, SSH hardening, import clé GitHub, UFW, qemu-guest-agent
- Disque VirtIO (performances optimales)
- CPU type `host` (pas de pénalité de virtualisation)
- Scripts `autostart.sh` / `destroy.sh`

## Structure

```
provider.tf       — requirements, provider bpg/proxmox, random ID
variables.tf      — locals : node, VM, réseau, cloud-init
image.tf          — téléchargement image cloud depuis Proxmox
cloudinit.tf      — upload snippets user-data et network-config
domain.tf         — définition de la VM (CPU, RAM, disque, réseau, cloud-init)
output.tf         — IP, ID VM, commande SSH
templates/
  user-data.yml.tpl   — cloud-init user data
  network.yml.tpl     — cloud-init network config
autostart.sh      — init/fmt/validate/plan/apply
destroy.sh        — destroy + cleanup local
```

## Prérequis

- Proxmox VE 8.x avec accès API
- OpenTofu CLI installé
- Token API Proxmox avec droits VM.* et Datastore.*
- SSH agent actif sur la machine locale (`ssh-add`)

## Configuration du token Proxmox

Dans l'interface Proxmox :
1. Datacenter → Permissions → API Tokens → Add
2. User : `root@pam` ou un user dédié
3. Cocher "Privilege Separation" = non (pour simplifier)
4. Copier le token généré

Puis créer un fichier `terraform.tfvars` :

```hcl
proxmox_api_url   = "https://192.168.11.100:8006/"
proxmox_api_token = "root@pam!tofu=xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
proxmox_ssh_user  = "root"
```

## Activer les snippets sur le datastore `local`

Dans Proxmox :
```
Datacenter → Storage → local → Edit → Content → cocher "Snippets"
```

## Démarrage rapide

```bash
# Ajuster locals dans variables.tf (node, gh_user, ip_config, etc.)

# Lancer
./autostart.sh

# Récupérer l'IP
tofu output vm_ipv4_address
```

## Destruction

```bash
./destroy.sh
```

## Dépannage

**VM ne démarre pas :**
- Vérifier que le datastore `local-lvm` existe et a de la place
- `qm list` sur le nœud Proxmox pour voir l'état

**Pas d'IP dans l'output :**
- Vérifier que `qemu-guest-agent` est installé et actif dans la VM
- Le provider attend l'agent pour récupérer l'IP

**Cloud-init ne s'applique pas :**
- Vérifier que le datastore `local` a le contenu "Snippets" activé
- Logs dans la VM : `/var/log/cloud-init-output.log`

**Erreur TLS :**
- `insecure = true` dans provider.tf pour les certificats auto-signés Proxmox
