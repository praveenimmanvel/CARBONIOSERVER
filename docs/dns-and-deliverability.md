# DNS & Email Authentication

- **MX (`kiranpro.shop`):** `10 mail.kiranpro.shop.`
- **SPF (`kiranpro.shop`):** `v=spf1 mx ip4:122.183.234.157 ~all`
- **DMARC (`_dmarc.kiranpro.shop`):** `v=DMARC1; p=quarantine; rua=mailto:dmarc@kiranpro.shop`
- **DKIM (`<SELECTOR>._domainkey.kiranpro.shop`):** Generated via `/opt/zextras/libexec/zmdkimkeyutil` (rotate any exposed private key before production use).
- **PTR (`122.183.234.157`):** Request ISP to map to `mail.kiranpro.shop`.
