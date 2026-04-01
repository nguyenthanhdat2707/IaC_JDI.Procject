variable "proxmox" {
  description = "Provider config cho Proxmox cluster"
  type = object({
    endpoint  = string
    api_token = string
    insecure  = bool
  })
  sensitive = true
}

variable "cluster" {
  description = "Biến chung cho cluster"
  type = object({
    name = string

    template = object({
      vmid      = number
      node_name = string
    })

    cloud_init = object({
      ci_user             = string
      ci_password         = string
      ssh_public_key_file = string
      nameserver          = string
      searchdomain        = string
    })

    storage = object({
      disk_storage      = string
      cloudinit_storage = string
    })

    clone = object({
      full = bool
    })
  })
  sensitive = true
}

variable "profiles" {
  description = "Profile mặc định theo role"
  type = map(object({
    cpu       = number
    memory_mb = number
    disk_gb   = number
    bridge    = string
  }))
}

variable "nodes" {
  description = "Danh sách VM thật sự cần tạo"
  type = map(object({
    role         = string
    vmid         = number
    node_name    = string
    ipv4_address = string
    ipv4_gateway = string
    bridge       = optional(string)
  }))
}

variable "ansible" {
  description = "Thông tin generate inventory cho Ansible"
  type = object({
    inventory_output_dir     = string
    group_name               = string
    control_plane_group_name = string
    worker_group_name        = string
    ssh_user                 = string
    ssh_private_key_file     = string
    become                   = bool
  })
}