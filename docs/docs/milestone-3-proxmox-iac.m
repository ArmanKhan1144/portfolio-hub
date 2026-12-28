# Milestone 3 — Proxmox Infrastructure-as-Code (Terraform + Ansible)

**Status:** Complete & Verified  
**Stack:** Proxmox VE · Terraform `v1.17.3` (`bpg/proxmox` `v0.127.0`) · Ansible Core `2.14.18` · Debian 12 (Bookworm) LXC · Nginx

> **OPSEC Note:** Management-plane IPs, hypervisor/router hostnames, API token secrets, SSH key material, and production guest IDs are intentionally omitted or replaced with placeholders (`<PROXMOX_NODE>`, `<PROXMOX_API_URL>`).

## Objective

Replace manual container provisioning and ad-hoc shell tweaks with a reproducible, drift-checked IaC pipeline that deploys and hardens isolated test workloads (`VMID 210–211`) on VLAN 90 (`10.90.0.0/24`) with zero impact on existing production guests.

## Architecture & Isolation

```text
[ iac-control (Debian 12 LXC, management plane) ]
   ├── Terraform v1.17.3 (bpg/proxmox v0.127.0)
   │     └── Least-privilege API token (terraform@pve!iac-token)
   │           └── Provisions via Proxmox REST API (<PROXMOX_API_URL>)
   └── Ansible Core 2.14.18 (dedicated Ed25519 SSH key)
         └── Configures & probes over routed VLAN 90 (10.90.0.0/24)
               ├── iac-web-210 (VMID 210, 10.90.0.210/24) — Hardened Nginx
               └── iac-ops-211 (VMID 211, 10.90.0.211/24) — Ops / HTTP Probe
