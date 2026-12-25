#!/bin/bash
set -euo pipefail
echo "Updating package metadata"
sudo apt-get update
echo "Upgrading installed packages"
sudo apt-get upgrade -y
echo "Package upgrade complete; reboot separately if required."
