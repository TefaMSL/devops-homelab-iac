output "provisioned_vms" {
  description = "Summary of provisioned Proxmox lab VMs"
  value = {
    for name, vm in proxmox_virtual_environment_vm.lab_node : name => {
      vm_id = vm.vm_id
      node  = vm.node_name
      tags  = vm.tags
    }
  }
}
