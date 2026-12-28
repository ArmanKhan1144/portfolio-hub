# Arman Khan — DevOps & Infrastructure Portfolio Hub

[![Deploy Arman Khan Portfolio](https://github.com/ArmanKhan1144/portfolio-hub/actions/workflows/deploy.yml/badge.svg)](https://github.com/ArmanKhan1144/portfolio-hub/actions/workflows/deploy.yml)

**Live Site:** https://armankhan1144.github.io/portfolio-hub/

## Architecture & Pipeline
- **Source & CI/CD:** GitHub Actions (`deploy.yml`) triggers automatically on every push to `main` (and supports manual runs via `workflow_dispatch`).
- **Hosting:** Static site in `./public` published to GitHub Pages via `actions/deploy-pages` with HTTPS enforced.
- **Security Headers Note:** A strict `public/_headers` ruleset (CSP, HSTS, `X-Frame-Options`, `X-Content-Type-Options`, `Permissions-Policy`) is maintained in the repo for future edge/custom-domain hosting (GitHub Pages does not apply `_headers` files natively).

## Active 2026 Lab Roadmap
- [x] **Milestone 1:** Automated GitHub Actions → GitHub Pages CI/CD pipeline (`armankhan1144.github.io/portfolio-hub`)
- | [**Zero-Trust DMZ & Edge Architecture**](docs/zero-trust-dmz-architecture.md) | MikroTik CCR1036, Proxmox LXC, Nginx, Cloudflare Tunnel | Completed
- [ ] **Milestone 3:** Infrastructure as Code (Terraform + Ansible) for repeatable Proxmox LXC/VM provisioning
