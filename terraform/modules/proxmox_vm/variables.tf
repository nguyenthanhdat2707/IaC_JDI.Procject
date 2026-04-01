variable "vm_spec" {
  type = object({
    name               = string
    role               = string
    vmid               = number
    node_name          = string
    template_vmid      = number
    template_node_name = string
    cpu                = number
    memory_mb          = number
    disk_gb            = number
    bridge             = string
    disk_storage       = string
    cloudinit_storage  = string
    full_clone         = bool
  })
}

variable "cloud_init" {
  type = object({
    ci_user        = string
    ci_password    = string
    ssh_public_key = string
    ipv4_address   = string
    ipv4_gateway   = string
    nameserver     = string
    searchdomain   = string
  })
  sensitive = true
}