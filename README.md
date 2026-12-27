# Arman Khan — DevOps & Infrastructure Portfolio Hub

[![Deploy Arman Khan Portfolio](https://github.com/ArmanKhan1144/portfolio-hub/actions/workflows/deploy.yml/badge.svg)](https://github.com/ArmanKhan1144/portfolio-hub/actions/workflows/deploy.yml)

**Live Site:** https://arman-khan-portfolio.pages.dev

## Architecture & Pipeline
- **Source & CI/CD:** GitHub Actions (`deploy.yml`) triggers automatically on every push to `main`.
- **Edge Hosting:** Deployed via `cloudflare/wrangler-action` to Cloudflare Pages using scoped repository secrets (`CLOUDFLARE_API_TOKEN`, `CLOUDFLARE_ACCOUNT_ID`).
- **Security Hardening:** Strict CSP, HSTS, `X-Frame-Options`, `X-Content-Type-Options`, and `Permissions-Policy` enforced at the edge via `public/_headers`.

## Active 2026 Lab Roadmap
- [x] **Milestone 1:** Automated GitHub Actions → Cloudflare Pages CI/CD pipeline with edge security headers
- [ ] **Milestone 2:** Proxmox DMZ VLAN 50 micro-segmentation behind MikroTik firewall, hardened Nginx reverse proxy, and Cloudflare Tunnel
- [ ] **Milestone 3:** Infrastructure as Code (Terraform + Ansible) for repeatable Proxmox LXC/VM provisioning
