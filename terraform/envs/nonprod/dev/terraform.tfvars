proxmox = {
  endpoint  = "https://10.10.10.150:8006/"
  api_token = "root@pam!IaC=4697bfa9-7f8f-4cbe-a74f-08fe20f65650"
  insecure  = true
}

cluster = {
  name = "lab-cluster-a"

  template = {
    vmid      = 9000
    node_name = "homelab"
  }

  cloud_init = {
    ci_user             = "ubuntu"
    ci_password         = "123456789"
    ssh_public_key_file = "/home/tdat/.ssh/id_ed25519.pub"
    nameserver          = "1.1.1.1"
    searchdomain        = "lab.local"
  }

  storage = {
    disk_storage      = "local-lvm"
    cloudinit_storage = "local-lvm"
  }

  clone = {
    full = true
  }
}

profiles = {
  control_plane = {
    cpu       = 2
    memory_mb = 4096
    disk_gb   = 16
    bridge    = "vmbr0"
  }

  worker = {
    cpu       = 2
    memory_mb = 4096
    disk_gb   = 16
    bridge    = "vmbr0"
  }
}

nodes = {
  vm01 = {
    role         = "control_plane"
    vmid         = 101
    node_name    = "homelab"
    ipv4_address = "10.10.10.11/24"
    ipv4_gateway = "10.10.10.1"
  }

  vm02 = {
    role         = "worker"
    vmid         = 102
    node_name    = "homelab"
    ipv4_address = "10.10.10.12/24"
    ipv4_gateway = "10.10.10.1"
  }
}

ansible = {
  inventory_output_dir     = "../../../../ansible/inventory/generated"
  group_name               = "k8s_nodes"
  control_plane_group_name = "control_plane"
  worker_group_name        = "workers"
  ssh_user                 = "ubuntu"
  ssh_private_key_file     = "/home/tdat/.ssh/id_ed25519"
  become                   = true
}