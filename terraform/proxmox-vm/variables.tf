variable "proxmox_endpoint" {
  type        = string
  description = "Proxmox VE API URL (e.g. https://192.0.2.5:8006/)"
}

variable "proxmox_api_token_id" {
  type        = string
  description = "Proxmox API token ID (e.g. terraform@pve!iac)"
}

variable "proxmox_api_token_secret" {
  type        = string
  sensitive   = true
  description = "Proxmox API token secret (pass via TF_VAR_proxmox_api_token_secret)"
}

variable "proxmox_insecure" {
  type        = bool
  default     = false
  description = "Skip TLS verification for self-signed lab certificates"
}

variable "proxmox_node" {
  type    = string
  default = "pve-node-01"
}

variable "template_vm_id" {
  type        = number
  default     = 9000
  description = "Cloud-init Ubuntu template VM ID"
}

variable "datastore_id" {
  type    = string
  default = "local-lvm"
}

variable "network_bridge" {
  type    = string
  default = "vmbr0"
}

variable "gateway_ip" {
  type    = string
  default = "192.0.2.1"
}

variable "dns_servers" {
  type    = list(string)
  default = ["1.1.1.1", "9.9.9.9"]
}

variable "ssh_user" {
  type    = string
  default = "devops"
}

variable "ssh_public_key" {
  type        = string
  description = "SSH public key injected via cloud-init"
}

variable "vms" {
  type = map(object({
    role      = string
    cores     = number
    memory_mb = number
    disk_gb   = number
    ipv4_cidr = string
    vlan_id   = optional(number)
  }))
  description = "Map of lab VMs to provision"
}
