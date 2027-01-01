#!/bin/bash

KEY="/run/media/cr4zypt/OUTPOST/keys/id.key"
IP=$(dig @192.168.1.254 outpost. A +short +noedns)
scp -i $KEY -r /DATA/GOOGLE_DRIVE/* outpost@$IP:/OUTPOST/GOOGLE_DRIVE
