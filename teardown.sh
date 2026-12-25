#!/usr/bin/env bash
set -euo pipefail
[ "$(id -u)" -eq 0 ] || { echo "run as root"; exit 1; }
swanctl --terminate --ike site2site || true
rm -f /etc/swanctl/conf.d/site2site.conf
swanctl --load-all
rm -f /etc/sysctl.d/99-ipsec.conf
