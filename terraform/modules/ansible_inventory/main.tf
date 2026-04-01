locals {
  control_plane_hosts = {
    for name, host in var.hosts :
    name => host if host.role == "control_plane"
  }

  worker_hosts = {
    for name, host in var.hosts :
    name => host if host.role == "worker"
  }

  inventory_yaml = yamlencode({
    all = {
      children = {
        (var.inventory.group_name) = {
          children = {
            (var.inventory.control_plane_group) = {
              hosts = {
                for name, host in local.control_plane_hosts :
                name => { ansible_host = host.ansible_host }
              }
            }
            (var.inventory.worker_group) = {
              hosts = {
                for name, host in local.worker_hosts :
                name => { ansible_host = host.ansible_host }
              }
            }
          }
        }
      }
    }
  })

  host_vars = {
    for name, host in var.hosts :
    name => yamlencode({
      k8s_role                 = host.role
      pve_node                 = host.node_name
      proxmox_vmid             = host.vmid
      ansible_user             = var.inventory.ssh_user
      ansible_become           = var.inventory.become
      ansible_ssh_private_key_file = var.inventory.ssh_private_key
    })
  }
}

resource "local_file" "inventory_file" {
  filename = "${var.inventory.output_dir}/10-k8s-nodes.yml"
  content  = local.inventory_yaml
}

resource "local_file" "host_vars" {
  for_each = local.host_vars

  filename = "${var.inventory.output_dir}/host_vars/${each.key}.yml"
  content  = each.value
}