#!/bin/bash

sudo mkdir -p /DATA/GOOGLE_DRIVE
sudo chown -R cr4zypt:cr4zypt /DATA
rclone copy GOOGLE_DRIVE: /DATA/GOOGLE_DRIVE --progress
