#!/bin/bash

set -euo pipefail

# base setup
sudo apt update
sudo apt install -y ca-certificates ssh curl vim gnupg xauth dnsmasq nftables keepassxc
sudo apt upgrade -y

# dnsmasq configuration
sudo systemctl disable --now systemd-resolved
sudo rm -f /etc/resolv.conf
echo "nameserver 127.0.0.1" | sudo tee /etc/resolv.conf

sudo mkdir -p /etc/dnsmasq.d
sudo cp dnsmasq/fqdn-filter.conf /etc/dnsmasq.d/fqdn-filter.conf
sudo dnsmasq --test
sudo systemctl enable --now dnsmasq


# nftables configuration
sudo cp nftables/nftables.conf /etc/nftables.conf
sudo nft -c -f /etc/nftables.conf
sudo systemctl enable --now nftables
sudo nft -f /etc/nftables.conf
sudo systemctl restart nftables
sudo systemctl restart dnsmasq
sudo nft list set inet filter allowed_ipv4

# ssh config
sudo cp ssh/sshd_config /etc/ssh/sshd_config
sudo systemctl restart sshd
# ssh-keygen -t ed25519 -a 100
