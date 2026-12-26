#!/bin/bash

KEY="/run/media/cr4zypt/OUTPOST/keys/id.key"
IP=$(dig @192.168.1.254 outpost. A +short +noedns)
ssh -Y -i $KEY outpost@$IP "/home/outpost/electrum-4.9.0-x86_64.AppImage"
