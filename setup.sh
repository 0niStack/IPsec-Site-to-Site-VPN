#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
[ "$(id -u)" -eq 0 ] || { echo "run as root"; exit 1; }
set -a; . ./config.env; set +a
case "${1:-}" in
  a) LOCAL_IP=$SITE_A_IP; REMOTE_IP=$SITE_B_IP; LOCAL_TS=$SITE_A_SUBNET; REMOTE_TS=$SITE_B_SUBNET ;;
  b) LOCAL_IP=$SITE_B_IP; REMOTE_IP=$SITE_A_IP; LOCAL_TS=$SITE_B_SUBNET; REMOTE_TS=$SITE_A_SUBNET ;;
  *) echo "usage: $0 a|b"; exit 1 ;;
esac
[ -n "${PSK:-}" ] || { echo "PSK empty, run ./gen-psk.sh"; exit 1; }
export LOCAL_IP REMOTE_IP LOCAL_TS REMOTE_TS PSK
apt-get update -qq
apt-get install -y strongswan strongswan-swanctl charon-systemd gettext-base
echo "net.ipv4.ip_forward=1" > /etc/sysctl.d/99-ipsec.conf
sysctl --system >/dev/null
envsubst < templates/site.conf.tpl > /etc/swanctl/conf.d/site2site.conf
chmod 600 /etc/swanctl/conf.d/site2site.conf
systemctl enable --now strongswan
if ufw status | grep -q "Status: active"; then
  ufw allow 500/udp
  ufw allow 4500/udp
  ufw route allow from "$LOCAL_TS" to "$REMOTE_TS"
  ufw route allow from "$REMOTE_TS" to "$LOCAL_TS"
fi
swanctl --load-all
swanctl --initiate --child lan || true
