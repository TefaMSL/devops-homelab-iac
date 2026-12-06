# DevOps Homelab — Infrastructure as Code (Terraform + Ansible)

![Terraform](https://img.shields.io/badge/Terraform-HCL-7B42BC?logo=terraform&logoColor=white)
![Ansible](https://img.shields.io/badge/Ansible-Playbooks-EE0000?logo=ansible&logoColor=white)
![Proxmox](https://img.shields.io/badge/Proxmox-VE-E57000?logo=proxmox&logoColor=white)
![Azure](https://img.shields.io/badge/Microsoft-Azure-0078D4?logo=microsoftazure&logoColor=white)
![License](https://img.shields.io/badge/license-MIT-green)

A hands-on **Infrastructure as Code (IaC)** and configuration management lab for provisioning and hardening hybrid infrastructure across **Proxmox VE** (on-prem homelab) and **Microsoft Azure** using **Terraform** and **Ansible**.

```mermaid
flowchart LR
  tf["Terraform (HCL)"] --> proxmox["Proxmox VE Cluster\n(Ubuntu VMs via Cloud-Init)"]
  tf --> azure["Azure Cloud\n(VNet · NSG · Linux VMs)"]
  proxmox --> inv["Ansible Inventory"]
  azure --> inv
  inv --> ans["Ansible Roles\n(Hardening · Docker · Wazuh Agent)"]
```

> [!NOTE]
> All IP addresses use RFC 5737 documentation ranges (`192.0.2.0/24`, `198.51.100.0/24`) and placeholder domains (`example.com`). Secrets are passed via `TF_VAR_*` environment variables or Ansible Vault.

## Repository Structure

```text
devops-homelab-iac/
├── terraform/
│   ├── proxmox-vm/              # Reusable Proxmox VE cloud-init VM module + lab environment
│   ├── azure-network-vm/        # Azure Resource Group, VNet, Subnet, NSG & Linux VM module
│   └── cloudflare-zero-trust/   # Cloudflare Zero Trust Tunnel, DNS CNAMEs & Access Policies
├── ansible/
│   ├── ansible.cfg
│   ├── inventory/hosts.ini  # Sanitized lab inventory
│   ├── playbooks/
│   │   ├── site.yml         # Full server bootstrap (hardening + docker + monitoring agent)
│   │   └── cisco_baseline.yml # Network baseline (NTP, Syslog, SSHv2)
│   └── roles/
│       ├── common_hardening/
│       └── docker_host/
├── scripts/
│   └── bootstrap_lab.sh     # Validate Terraform + syntax-check Ansible locally
└── .github/workflows/ci.yml # terraform fmt/validate + ansible-lint + shellcheck
```

## Quick Start

### 1. Provision Proxmox Lab VMs (Terraform)
```bash
cd terraform/proxmox-vm
cp terraform.tfvars.example terraform.tfvars
export TF_VAR_proxmox_api_token_secret="your-token-secret"
terraform init
terraform plan
terraform apply
```

### 2. Provision Azure Network + VM (Terraform)
```bash
cd terraform/azure-network-vm
cp terraform.tfvars.example terraform.tfvars
az login
terraform init && terraform plan
```

### 3. Configure & Harden Servers (Ansible)
```bash
cd ansible
ansible-playbook -i inventory/hosts.ini playbooks/site.yml --check --diff
ansible-playbook -i inventory/hosts.ini playbooks/site.yml
```

## License

[MIT](./LICENSE)
