# Vault

Vault is a small Ubuntu firewall setup that combines `dnsmasq` and `nftables` to allow outbound HTTP/HTTPS traffic only to explicitly whitelisted domain names.

## How it works

1. `dnsmasq` listens locally on port 53 and forwards DNS queries to Cloudflare (`1.1.1.1`) and Google (`8.8.8.8`).
2. DNS responses for whitelisted domains are automatically added to dynamic `nftables` sets.
3. `nftables` restricts outbound traffic:
   - DNS access is limited to the configured upstream resolvers.
   - HTTP and HTTPS are accepted only for IP addresses in the whitelisted sets.
   - Existing connections, loopback traffic, ICMP, DHCP, and established traffic are accepted as needed.
   - Other outbound traffic is logged and dropped.
4. Entries expire after one hour; `nftables` removes expired entries every five minutes.

## Files

- `setup.sh` - installs dependencies and applies both configurations.
- `dnsmasq/whitelist.conf` - local DNS resolver configuration and domain whitelist.
- `nftables/nftables.conf` - firewall rules and dynamic IPv4/IPv6 sets.

## Requirements

- Ubuntu or Debian-based Linux
- `sudo` access
- A systemd-based installation
- An Internet connection for package installation and DNS access

## Installation

Run the setup script from the repository root:

```bash
cd vault
sudo ./setup.sh
```

The script:

- installs `dnsmasq` and `nftables`;
- disables and stops `systemd-resolved`;
- configures `/etc/resolv.conf` to use the local resolver;
- installs the DNS and firewall configuration files;
- enables and starts both services.

> **Warning:** This configuration sets a restrictive default-deny outbound firewall policy. Review the rules before running it on a production or remotely managed server. Confirm that console or out-of-band access is available in case SSH access is interrupted.

## Adding a whitelisted domain

Edit `dnsmasq/whitelist.conf` and add IPv4 and IPv6 `nftset` directives:

```text
nftset=/example.com/4#inet#filter#allowed_ipv4
nftset=/example.com/6#inet#filter#allowed_ipv6
```

Then copy the file and restart `dnsmasq`:

```bash
sudo cp dnsmasq/whitelist.conf /etc/dnsmasq.d/fqdn-filter.conf
sudo dnsmasq --test
sudo systemctl restart dnsmasq
```

Resolve the domain so `dnsmasq` populates the firewall sets:

```bash
nslookup example.com 127.0.0.1
```

Check the active IPv4 set:

```bash
sudo nft list set inet filter allowed_ipv4
```

## Verification

Check service status:

```bash
sudo systemctl status dnsmasq
sudo systemctl status nftables
```

Test DNS resolution:

```bash
nslookup pt.archive.ubuntu.com 127.0.0.1
```

Test a whitelisted HTTPS endpoint:

```bash
curl -I https://pt.archive.ubuntu.com
```

Inspect firewall counters and dropped packets:

```bash
sudo nft list ruleset
sudo journalctl -u nftables
sudo journalctl -u dnsmasq
```

## Managing the firewall

Validate a configuration before applying it:

```bash
sudo nft -c -f /etc/nftables.conf
```

Apply the configuration:

```bash
sudo nft -f /etc/nftables.conf
```

Restart `nftables`:

```bash
sudo systemctl restart nftables
```

To stop the firewall ruleset:

```bash
sudo nft flush ruleset
```

> The `dnsmasq` configuration currently has no upstream `resolv.conf` fallback. DNS only works through `1.1.1.1` and `8.8.8.8`, and HTTP/HTTPS access depends on the dynamic address sets being populated.
