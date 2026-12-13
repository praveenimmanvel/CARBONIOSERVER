# SSL/TLS Certificate Setup

1. Generate a 2048-bit RSA key (`mail.kiranpro.shop.key`, mode `0600`) and CSR with SAN (`DNS:mail.kiranpro.shop`) in `/tmp/carbonio-ssl`.
2. Request a certificate with `certbot certonly --manual --preferred-challenges dns` and add the `_acme-challenge.mail.kiranpro.shop` TXT record in AWS Route 53.
3. Combine the chain with ISRG Root X1 (`/tmp/isrgrootx1.pem`), verify with `zmcertmgr verifycrt comm`, deploy with `zmcertmgr deploycrt comm`, restart `carbonio.target`, and check `zmcertmgr viewdeployedcrt`.
