output "name" {
  value = proxmox_virtual_environment_vm.this.name
}

output "role" {
  value = var.vm_spec.role
}

output "node_name" {
  value = var.vm_spec.node_name
}

output "vmid" {
  value = var.vm_spec.vmid
}

output "ipv4_address" {
  value = split("/", var.cloud_init.ipv4_address)[0]
}