resource "proxmox_virtual_environment_vm" "this" {
  name      = var.vm_spec.name
  node_name = var.vm_spec.node_name
  vm_id     = var.vm_spec.vmid
  started   = false
  on_boot   = true

  clone {
    vm_id = var.vm_spec.template_vmid
    full  = var.vm_spec.full_clone

    node_name = (
      var.vm_spec.template_node_name != var.vm_spec.node_name
      ? var.vm_spec.template_node_name
      : null
    )
  }

  cpu {
    cores = var.vm_spec.cpu
  }

  memory {
    dedicated = var.vm_spec.memory_mb
  }

  disk {
    datastore_id = var.vm_spec.disk_storage
    interface    = "scsi0"
    size         = var.vm_spec.disk_gb
  }

  initialization {
    datastore_id = var.vm_spec.cloudinit_storage

    ip_config {
      ipv4 {
        address = var.cloud_init.ipv4_address
        gateway = var.cloud_init.ipv4_gateway
      }
    }

    user_account {
      username = var.cloud_init.ci_user
      password = var.cloud_init.ci_password
      keys     = [var.cloud_init.ssh_public_key]
    }

    dns {
      servers = [var.cloud_init.nameserver]
      domain  = var.cloud_init.searchdomain
    }
  }

  network_device {
    bridge = var.vm_spec.bridge
  }
}