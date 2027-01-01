# Outpost

Configuration and setup files for the homelab outpost server.

## Setup

From this folder, run:

```bash
sudo ./setup.sh
```

The script installs required packages and configures DNS, firewall, and SSH.

## Contents

- `dnsmasq/` — DNS configuration. It listens locally and forwards approved domains to Cloudflare DNS.
- `nftables/` — Firewall configuration. It defines allowed traffic and dynamic DNS-based firewall sets.
- `ssh/` — SSH server configuration. It requires key-based authentication and disables password login.
- `setup.sh` — Automated setup script for installing packages and applying the configurations.

## Logs

- DNS queries: `tail -20f /var/log/dnsmasq.log`
- Blocked firewall output: `tail -20f /var/log/kern.log | grep -i NFT-OUT-DROP`
- SSH authentication: `sudo journalctl -u ssh`
- Service status and setup troubleshooting:

```bash
sudo systemctl status dnsmasq nftables sshd
sudo journalctl -u dnsmasq -u nftables -u sshd
```
