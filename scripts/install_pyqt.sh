#!/bin/bash
set -euo pipefail
echo "Install PyQt module"
sudo apt-get update
sudo apt-get install -y python3 python3-pyqt5
echo "PyQt package installation complete."
