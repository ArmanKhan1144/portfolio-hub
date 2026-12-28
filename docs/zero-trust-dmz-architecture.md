# Zero-Trust DMZ Micro-Segmentation & Outbound-Only Edge Exposure

**Stack:** MikroTik CCR1036 (RouterOS 7.x) · Proxmox VE 8.x (Unprivileged Debian 12 LXC) · Nginx · Cloudflare Tunnel (`cloudflared`)  
**Focus:** Network Micro-Segmentation (802.1Q VLAN) · Stateful L3 Isolation · Attack-Surface Reduction · Zero-Inbound Edge Publishing

---

## Executive Overview

Exposing self-hosted web workloads traditionally requires inbound NAT port forwarding on the perimeter router, expanding the external attack surface and risking lateral movement if a web service is compromised.

This project implements a defense-in-depth DMZ architecture on production hardware:
* **L2/L3 Micro-Segmentation:** Isolated workload on dedicated 802.1Q **VLAN 90** (`10.90.0.0/24`) trunked from a MikroTik CCR1036 core router to a VLAN-aware Proxmox VE bridge.
* **Strict Lateral-Movement Prevention:** Top-priority stateful firewall rules drop all `RFC1918` east-west traffic and block access to the router management plane (`input` chain), logging every blocked probe.
* **Hardened Unprivileged Origin:** Debian 12 unprivileged LXC running Nginx bound strictly to loopback (`127.0.0.1:80`), hiding server versions, enforcing `GET`/`HEAD`-only methods, and injecting OWASP security headers.
* **Zero Open Inbound Ports:** Public HTTPS (`HTTP/2` + post-quantum `X25519MLKEM768` key exchange) served exclusively over an outbound-initiated Cloudflare Tunnel with zero router NAT rules.

---

## Architecture

```mermaid
flowchart LR
    Internet((Public Internet)) -->|HTTPS / TLS 1.3| CF[Cloudflare Edge]
    
    subgraph CoreRouter [MikroTik CCR1036 - Core Router]
        WAN[WAN1 / WAN2 Egress]
        FW{Stateful Firewall<br/>VLAN 90 Policy}
        MGMT[Router Mgmt Plane<br/>10.90.0.1]
    end

    subgraph ProxmoxHost [Proxmox VE Node - VLAN-Aware vmbr0]
        subgraph LXC [Unprivileged LXC - VLAN 90 / 10.90.0.10]
            CFD[cloudflared<br/>Outbound HTTP/2 Tunnel]
            NGX[Hardened Nginx<br/>127.0.0.1:80 Only]
            CFD -->|Local Loopback| NGX
        end
    end

    subgraph InternalLAN [Internal Production Networks]
        PROD[Internal Services<br/>RFC1918 Subnets]
    end

    CFD -.->|Outbound-Only Tunnel| FW
    FW -->|Permit Outbound WAN| WAN
    WAN -.->|Encrypted Tunnel| CF
    LXC --x|BLOCKED: DMZ-BLOCK-| PROD
    LXC --x|BLOCKED: DMZ-INPUT-DROP-| MGMT
