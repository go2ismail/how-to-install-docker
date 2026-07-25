#!/bin/bash

# ============================================================
# install_docker.sh
# Automated Docker installation script for Ubuntu VPS
# Repo: https://github.com/go2ismail/how-to-install-docker.git
# ============================================================

set -e

INFO="\e[36m[i]\e[0m"
SUCCESS="\e[32m[v]\e[0m"
ERROR="\e[31m[x]\e[0m"

# Check if script is run with sudo / root
if [ "$EUID" -ne 0 ]; then
  echo -e "$ERROR This script must be run with sudo."
  echo "  Usage: sudo ./install_docker.sh"
  exit 1
fi

echo -e "$INFO Starting Docker installation..."

# ------------------------------------------------------------
# 1. Update package index
# ------------------------------------------------------------
echo -e "$INFO Updating package list..."
apt update -y

# ------------------------------------------------------------
# 2. Install prerequisite packages
# ------------------------------------------------------------
echo -e "$INFO Installing prerequisite packages..."
apt install -y ca-certificates curl gnupg lsb-release

# ------------------------------------------------------------
# 3. Add Docker's official GPG key
# ------------------------------------------------------------
echo -e "$INFO Adding Docker GPG key..."
install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
chmod a+r /etc/apt/keyrings/docker.asc

# ------------------------------------------------------------
# 4. Set up Docker repository (stable)
# ------------------------------------------------------------
echo -e "$INFO Adding Docker repository..."
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu \
  $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \
  tee /etc/apt/sources.list.d/docker.list > /dev/null

# ------------------------------------------------------------
# 5. Update package index again & install Docker
# ------------------------------------------------------------
echo -e "$INFO Updating package list with Docker repo..."
apt update -y

echo -e "$INFO Installing Docker Engine..."
apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# ------------------------------------------------------------
# 6. Verify installation
# ------------------------------------------------------------
echo ""
echo -e "$SUCCESS Installation complete!"
echo ""
echo -e "$INFO Installed Docker version:"
docker --version

echo ""
echo -e "$INFO Installed Docker Compose version:"
docker compose version

echo ""
echo -e "$INFO Running test container (hello-world)..."
docker run hello-world

echo ""
echo -e "$SUCCESS All steps completed successfully!"
echo ""
echo "  Note: You are NOT added to the docker group, so"
echo "  every docker command MUST be prefixed with sudo."
echo "  Example: sudo docker ps"
echo ""