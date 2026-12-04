terraform {
  required_version = ">= 1.6.0"
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.66"
    }
  }
}

provider "proxmox" {
  endpoint  = var.proxmox_endpoint
  api_token = "${var.proxmox_api_token_id}=${var.proxmox_api_token_secret}"
  insecure  = var.proxmox_insecure
}

resource "proxmox_virtual_environment_vm" "lab_node" {
  for_each = var.vms

  name        = each.key
  description = "Managed by Terraform — ${each.value.role}"
  node_name   = var.proxmox_node
  tags        = ["terraform", "homelab", each.value.role]

  clone {
    vm_id = var.template_vm_id
    full  = true
  }

  agent {
    enabled = true
  }

  cpu {
    cores = each.value.cores
    type  = "x86-64-v2-AES"
  }

  memory {
    dedicated = each.value.memory_mb
  }

  disk {
    datastore_id = var.datastore_id
    interface    = "scsi0"
    size         = each.value.disk_gb
    discard      = "on"
    ssd          = true
  }

  network_device {
    bridge  = var.network_bridge
    vlan_id = each.value.vlan_id
  }

  initialization {
    ip_config {
      ipv4 {
        address = each.value.ipv4_cidr
        gateway = var.gateway_ip
      }
    }
    dns {
      servers = var.dns_servers
    }
    user_account {
      username = var.ssh_user
      keys     = [var.ssh_public_key]
    }
  }
}
