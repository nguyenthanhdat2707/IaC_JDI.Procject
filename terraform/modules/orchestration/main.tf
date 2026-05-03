locals {
  effective_nodes = {
    for name, node in var.nodes :
    name => merge(
      var.profiles[node.role],
      node,
      {
        name               = name
        bridge             = coalesce(node.bridge, var.profiles[node.role].bridge)
        template_vmid      = var.cluster.templates[node.node_name].vmid
        template_node_name = coalesce(var.cluster.templates[node.node_name].node_name, node.node_name)
      }
    )
  }

  ansible_hosts = {
    for name, node in local.effective_nodes :
    name => {
      ansible_host       = split("/", node.ipv4_address)[0]
      role               = node.role
      node_name          = node.node_name
      vmid               = node.vmid
      template_vmid      = node.template_vmid
      template_node_name = node.template_node_name
    }
  }
}

module "vms" {
  source   = "../proxmox_vm"
  for_each = local.effective_nodes

  vm_spec = {
    name               = each.value.name
    role               = each.value.role
    vmid               = each.value.vmid
    node_name          = each.value.node_name
    template_vmid      = each.value.template_vmid
    template_node_name = each.value.template_node_name
    cpu                = each.value.cpu
    memory_mb          = each.value.memory_mb
    disk_gb            = each.value.disk_gb
    bridge             = each.value.bridge
    disk_storage       = var.cluster.storage.disk_storage
    cloudinit_storage  = var.cluster.storage.cloudinit_storage
    full_clone         = var.cluster.clone.full
  }

  cloud_init = {
    ci_user        = var.cluster.cloud_init.ci_user
    ci_password    = var.cluster.cloud_init.ci_password
    ssh_public_key = trimspace(file(var.cluster.cloud_init.ssh_public_key_file))
    ipv4_address   = each.value.ipv4_address
    ipv4_gateway   = each.value.ipv4_gateway
    nameserver     = var.cluster.cloud_init.nameserver
    searchdomain   = var.cluster.cloud_init.searchdomain
  }
}

module "ansible_inventory" {
  source = "../ansible_inventory"

  inventory = {
    output_dir          = var.ansible.inventory_output_dir
    group_name          = var.ansible.group_name
    control_plane_group = var.ansible.control_plane_group_name
    worker_group        = var.ansible.worker_group_name
  }

  hosts = local.ansible_hosts
}
