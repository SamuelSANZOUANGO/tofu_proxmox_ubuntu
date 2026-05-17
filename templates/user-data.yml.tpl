#cloud-config
hostname: ${hostname}
timezone: ${timezone}
manage_etc_hosts: true

users:
  - name: ${ssh_user}
    groups: sudo
    shell: /bin/bash
    sudo: ALL=(ALL) NOPASSWD:ALL
    ssh_import_id:
      - gh:${gh_user}

package_update: true
package_upgrade: true
packages:
  - qemu-guest-agent
  - curl
  - vim
  - git
  - ufw

write_files:
  - path: /etc/ssh/sshd_config.d/99-hardening.conf
    content: |
      Port ${ssh_port}
      PermitRootLogin no
      PasswordAuthentication no
      PubkeyAuthentication yes
      AuthorizedKeysFile .ssh/authorized_keys
      X11Forwarding no
      MaxAuthTries 3

runcmd:
  - systemctl enable --now qemu-guest-agent
  - ufw allow ${ssh_port}/tcp
  - ufw --force enable
  - systemctl restart ssh

final_message: "Cloud-init terminé sur ${hostname} après $UPTIME secondes."
