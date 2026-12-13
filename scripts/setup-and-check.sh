#!/usr/bin/env bash
set -euo pipefail

CARBONIO_INSTALLER_URL="https://docs.zextras.com/carbonio-ce/html/_downloads/bed211d6fc1b9ca35f15be01eb9aa3fc/install_carbonio_ce_singleserver_ubuntu.sh"

case "${1:-check}" in
  download-installer)
    wget -O install_carbonio_ce_singleserver_ubuntu.sh "$CARBONIO_INSTALLER_URL"
    chmod +x install_carbonio_ce_singleserver_ubuntu.sh
    echo "Downloaded and marked executable: install_carbonio_ce_singleserver_ubuntu.sh"
    ;;
  check)
    echo "=== Carbonio & Supporting Services ==="
    systemctl list-units --type=service --all | grep -Ei 'carbonio|zextras|service-discover|postgresql|rabbitmq|redis|nginx' || true
    echo "=== PostgreSQL 16 Status ==="
    systemctl status postgresql@16-main --no-pager -l || true
    echo "=== Public DNS Checks ==="
    dig @1.1.1.1 +short A mail.kiranpro.shop || true
    dig @1.1.1.1 +short MX kiranpro.shop || true
    dig @1.1.1.1 +short TXT kiranpro.shop || true
    dig @1.1.1.1 +short TXT _dmarc.kiranpro.shop || true
    dig @1.1.1.1 +short -x 122.183.234.157 || true
    ;;
  *)
    echo "Usage: $0 {check|download-installer}"
    exit 1
    ;;
esac
