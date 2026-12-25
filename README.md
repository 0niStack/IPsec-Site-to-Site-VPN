# ipsec-s2s

Site-to-site IPsec (strongSwan, IKEv2, PSK) for Ubuntu 24.04.

## Use

1. Edit `config.env` with both public IPs and subnets
2. `./gen-psk.sh`
3. Copy the whole folder to both gateways
4. Site A: `sudo ./setup.sh a`
5. Site B: `sudo ./setup.sh b`
6. `sudo ./verify.sh a` or `sudo ./verify.sh b`

`SITE_A_TEST_IP` and `SITE_B_TEST_IP` must be addresses on the gateways inside their own subnets.

## Behind NAT

Forward UDP 500 and 4500 to the gateway. Exclude traffic between the two subnets from any masquerade rule:

    iptables -t nat -I POSTROUTING -s 10.0.1.0/24 -d 10.0.2.0/24 -j ACCEPT

## Troubleshooting

- `NO_PROPOSAL_CHOSEN`: proposals differ between sides
- `AUTH_FAILED`: PSK or ID mismatch
- SA up, no traffic: forwarding, firewall route rule, or masquerade catching tunnel traffic
- Logs: `journalctl -u strongswan -f`

## Remove

`sudo ./teardown.sh`
