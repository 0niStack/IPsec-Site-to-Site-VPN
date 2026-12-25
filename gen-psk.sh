#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
psk=$(openssl rand -base64 32)
sed -i "s|^PSK=.*|PSK=${psk}|" config.env
echo "PSK written to config.env, copy config.env to both sites"
