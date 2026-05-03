# Infrastructure JustDoIt Project

Flow chinh cua repo nay:

1. Ansible `playbooks/download_image.yml`
   Tai Ubuntu cloud image ve cac Proxmox host.

2. Ansible `playbooks/golden_template.yml`
   Tao VM base tu cloud image tren tung Proxmox node, gan cloud-init drive, roi convert thanh template rieng cho node do.

3. Terraform `terraform/envs/nonprod/dev`
   Clone VM tu template cua dung Proxmox node, gan CPU/RAM/disk/network/cloud-init, va generate inventory cho Ansible.

4. Ansible `playbooks/install_kubeadm.yml`
   Cai `containerd`, `kubelet`, `kubeadm`, `kubectl` tren tat ca node.

5. Ansible `playbooks/cluster_k8s.yml`
   Chay `kubeadm init` tren control plane de tao cluster va sinh lenh `join`.

6. Ansible `playbooks/worker_join.yml`
   Cho worker join vao cluster bang lenh `kubeadm join`.

7. Ansible `playbooks/install_cilium.yml`
   Cai Cilium de cluster co CNI va pod network.

Ghi chu:

- `clone_template.yml` co trong repo nhung chi la nhanh clone thu cong bang Ansible, khong phai flow chinh hien tai.
- Flow chinh hien tai la: `download image -> golden template -> terraform provision -> kubeadm init/join -> cilium`.
- Voi nhieu Proxmox node, khai bao template theo node trong `cluster.templates`, vi moi node co the co template VMID rieng.
- Terraform hien dung mot Proxmox API endpoint, nen gia dinh cac PVE node nam trong cung Proxmox cluster. Neu la cac PVE standalone rieng le, can tach provider endpoint/token theo tung node.
