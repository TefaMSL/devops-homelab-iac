variable "prefix" {
  type    = string
  default = "homelab"
}

variable "resource_group_name" {
  type    = string
  default = "rg-devops-homelab"
}

variable "location" {
  type    = string
  default = "westeurope"
}

variable "vnet_cidr" {
  type    = string
  default = "198.51.100.0/24"
}

variable "subnet_cidr" {
  type    = string
  default = "198.51.100.0/26"
}

variable "admin_source_cidr" {
  type        = string
  default     = "203.0.113.10/32"
  description = "Restrict SSH inbound access to your public IP/32"
}

variable "vm_size" {
  type    = string
  default = "Standard_B2s"
}

variable "admin_username" {
  type    = string
  default = "devops"
}

variable "ssh_public_key" {
  type        = string
  description = "SSH public key for the Azure Linux VM"
}

variable "tags" {
  type = map(string)
  default = {
    Environment = "lab"
    ManagedBy   = "terraform"
    Project     = "devops-homelab-iac"
  }
}
