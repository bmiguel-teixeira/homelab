#!/bin/bash

# base setup
sudo apt update
sudo apt install -y ca-certificates curl gnupg xauth
sudo apt install -y dnsmasq nftables
sudo apt upgrade -y

# dnsmasq configuration
sudo systemctl disable --now systemd-resolved
sudo rm -f /etc/resolv.conf
echo "nameserver 127.0.0.1" | sudo tee /etc/resolv.conf

sudo cp dnsmasq.conf /etc/dnsmasq.d/fqdn-filter.conf
sudo dnsmasq --test
sudo systemctl enable --now dnsmasq
sudo systemctl restart dnsmasq
sudo systemctl status dnsmasq


# nftables configuration
sudo cp nftables/nftables.conf /etc/nftables.conf
sudo nft -c -f /etc/nftables.conf
sudo systemctl enable --now nftables
sudo nft -f /etc/nftables.conf
sudo systemctl restart nftables
sudo systemctl status nftables
sudo nft list set inet filter allowed_ipv4



