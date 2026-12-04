output "public_ip_address" {
  description = "Assigned static public IP of the lab VM"
  value       = azurerm_public_ip.vm.ip_address
}

output "ssh_command" {
  description = "Ready-to-use SSH command"
  value       = "ssh ${var.admin_username}@${azurerm_public_ip.vm.ip_address}"
}
