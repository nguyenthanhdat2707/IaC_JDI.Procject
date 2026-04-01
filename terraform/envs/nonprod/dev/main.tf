provider "proxmox" {
  endpoint  = var.proxmox.endpoint
  api_token = var.proxmox.api_token
  insecure  = var.proxmox.insecure
}

module "orchestration" {
  source = "../../../modules/orchestration"

  cluster  = var.cluster
  profiles = var.profiles
  nodes    = var.nodes
  ansible  = var.ansible
}