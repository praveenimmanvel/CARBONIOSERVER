# Carbonio Mail Server on Ubuntu 24

End-to-end deployment, TLS certificate, DNS, and email authentication runbook for **Carbonio Community Edition (CE)** on **Ubuntu 24.04 LTS**.

## Server Overview
- **Mail Domain:** `kiranpro.shop`
- **Mail Hostname:** `mail.kiranpro.shop`
- **Public IP:** `122.183.234.157`
- **DNS Provider:** AWS Route 53
- **SSL Provider:** Let's Encrypt (DNS-01 Challenge)

## Setup Summary
1. Configure Ubuntu 24 with a static IPv4 address, `en_US.UTF-8` locale, hostname `mail.kiranpro.shop`, IPv4-only `/etc/hosts`, and required firewall/port-forwarding rules.
2. Add the Zextras repository, upgrade packages, run the Carbonio CE single-server installer, set the `zextras` admin password, and verify services (`carbonio.target`, PostgreSQL, service-discover).
3. Set Public Service Protocol to `https` and Public Service Port to `443` in the Admin Panel.
4. Generate an RSA key and CSR with SAN, issue a Let's Encrypt certificate via Route 53 DNS-01, assemble the CA chain with ISRG Root X1, and deploy via `zmcertmgr`.
5. Configure Route 53 (`A`, `MX`, `SPF`, `DMARC`, `DKIM`), rotate any exposed DKIM key, request PTR (`122.183.234.157` -> `mail.kiranpro.shop`) from the ISP, and verify external delivery headers.
