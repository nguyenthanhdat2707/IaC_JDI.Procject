variable "inventory" {
  type = object({
    output_dir          = string
    group_name          = string
    control_plane_group = string
    worker_group        = string
  })
}

variable "hosts" {
  type = map(object({
    ansible_host       = string
    role               = string
    node_name          = string
    vmid               = number
    template_vmid      = number
    template_node_name = string
  }))
}
