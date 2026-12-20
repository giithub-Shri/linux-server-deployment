#!/bin/bash
set -e

PROJECT_DIR="/home/shri/linux-server-deployment"

echo "Updating packages..."
sudo apt update
sudo apt install -y python3-venv python3-pip nginx

echo "Creating virtual environment..."
cd "$PROJECT_DIR"
python3 -m venv .venv

echo "Installing Python dependencies..."
.venv/bin/pip install -r requirements.txt

echo "Setting permissions..."
chmod +x scripts/*.sh

echo "Reloading systemd..."
sudo systemctl daemon-reload

echo "Setup completed."
