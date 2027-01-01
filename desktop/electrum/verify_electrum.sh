#!/bin/bash


gpg --import electrum_gpg.key
gpg --verify electrum-*-x86_64.AppImage.asc

gpg --fingerprint 6694D8DE7BE8EE5631BED9502BD5824B7F9470E6
