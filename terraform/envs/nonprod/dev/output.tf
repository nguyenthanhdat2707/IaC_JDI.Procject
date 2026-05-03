output "effective_nodes" {
  value     = module.orchestration.effective_nodes
  sensitive = true
}

output "ansible_hosts" {
  value     = module.orchestration.ansible_hosts
  sensitive = true
}
