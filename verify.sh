#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
set -a; . ./config.env; set +a
case "${1:-}" in
  a) target=$SITE_B_TEST_IP; src=$SITE_A_TEST_IP ;;
  b) target=$SITE_A_TEST_IP; src=$SITE_B_TEST_IP ;;
  *) echo "usage: $0 a|b"; exit 1 ;;
esac
swanctl --list-sas
ip -s xfrm state
ping -c 3 -I "$src" "$target"
