#!/bin/bash

# ============================================================
# install_docker.sh
# Script instalasi Docker untuk Ubuntu VPS
# Repo: https://github.com/go2ismail/how-to-install-docker.git
# ============================================================

set -e

WARNING="\e[33m[!]\e[0m"
INFO="\e[36m[i]\e[0m"
SUCCESS="\e[32m[v]\e[0m"
ERROR="\e[31m[x]\e[0m"

# Cek apakah script dijalankan dengan sudo / root
if [ "$EUID" -ne 0 ]; then
  echo -e "$ERROR Script ini harus dijalankan dengan sudo."
  echo "  Contoh: sudo ./install_docker.sh"
  exit 1
fi

echo -e "$INFO Memulai instalasi Docker..."

# ------------------------------------------------------------
# 1. Update package index
# ------------------------------------------------------------
echo -e "$INFO Mengupdate package list..."
apt update -y

# ------------------------------------------------------------
# 2. Install paket prerequisite
# ------------------------------------------------------------
echo -e "$INFO Menginstall paket prerequisite..."
apt install -y ca-certificates curl gnupg lsb-release

# ------------------------------------------------------------
# 3. Tambah GPG key resmi Docker
# ------------------------------------------------------------
echo -e "$INFO Menambahkan GPG key Docker..."
install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
chmod a+r /etc/apt/keyrings/docker.asc

# ------------------------------------------------------------
# 4. Setup repository Docker (stable)
# ------------------------------------------------------------
echo -e "$INFO Menambahkan repository Docker..."
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu \
  $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \
  tee /etc/apt/sources.list.d/docker.list > /dev/null

# ------------------------------------------------------------
# 5. Update package index (lagi) & install Docker
# ------------------------------------------------------------
echo -e "$INFO Mengupdate package list dengan repo Docker..."
apt update -y

echo -e "$INFO Menginstall Docker Engine..."
apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# ------------------------------------------------------------
# 6. Verifikasi instalasi
# ------------------------------------------------------------
echo ""
echo -e "$SUCCESS Instalasi selesai!"
echo ""
echo -e "$INFO Versi Docker yang terinstall:"
docker --version

echo ""
echo -e "$INFO Versi Docker Compose yang terinstall:"
docker compose version

echo ""
echo -e "$INFO Menjalankan test container (hello-world)..."
docker run hello-world

echo ""
echo -e "$SUCCESS Semua langkah berhasil!"
echo ""
echo "  Catatan: Karena Anda tidak menambahkan user ke grup docker,"
echo "  setiap perintah docker HARUS menggunakan sudo."
echo "  Contoh: sudo docker ps"
echo ""