#!/bin/bash

sudo cp scripts/nas_unlock.sh /usr/local/bin/nas_unlock
sudo chmod +x /usr/local/bin/nas_unlock

sudo cp scripts/outpost.sh /usr/local/bin/outpost
sudo chmod +x /usr/local/bin/outpost

sudo cp scripts/kp.sh /usr/local/bin/kp
sudo chmod +x /usr/local/bin/kp

sudo cp scripts/nas_status.sh /usr/local/bin/nas_status
sudo chmod +x /usr/local/bin/nas_status

sudo cp scripts/outpost_electrum.sh /usr/local/bin/outpost_electrum
sudo chmod +x /usr/local/bin/outpost_electrum

sudo cp scripts/sync_google_drive.sh /usr/local/bin/sync_google_drive
sudo chmod +x /usr/local/bin/sync_google_drive

sudo cp scripts/electrum.sh /usr/local/bin/electrum
sudo chmod +x /usr/local/bin/electrum
sudo cp electrum/electrum-4.9.0-x86_64.AppImage /home/cr4zypt/electrum.AppImage
sudo chmod +x /home/cr4zypt/electrum.AppImage

sudo cp scripts/sync_google_drive_to_outpost.sh /usr/local/bin/sync_google_drive_to_outpost
sudo chmod +x /usr/local/bin/sync_google_drive_to_outpost

sudo cp qr_code_gen/qr_code_gen /usr/local/bin/qr_code_gen
sudo chmod +x /usr/local/bin/qr_code_gen
