# How To Install Docker

This repository provides an automated script to install **Docker Engine** + **Docker Compose** on an **Ubuntu VPS**.

> **Repo URL:** https://github.com/go2ismail/how-to-install-docker.git
> **Video Tutorial:** [![YouTube](https://img.shields.io/badge/YouTube-FF0000?style=for-the-badge&logo=youtube&logoColor=white)](https://www.youtube.com/watch?v=diEwoDsNY7o)

<p align="center">
  <a href="https://www.youtube.com/watch?v=diEwoDsNY7o" target="_blank">
    <img src="https://img.youtube.com/vi/diEwoDsNY7o/maxresdefault.jpg" alt="Video Tutorial Cara Install Docker di Ubuntu VPS" width="100%" style="max-width: 720px; border-radius: 8px;" />
  </a>
  <br/>
  <sub>▶️ Klik gambar di atas untuk menonton video tutorial</sub>
</p>

---

## Prerequisites

- Ubuntu VPS (20.04 / 22.04 / 24.04)
- **root** access or a user with **sudo** privileges
- Internet connection

---

## Step-by-Step Guide

### 1. Login to your VPS

SSH into your server using the following IP:

```bash
ssh root@213.199.54.49
```

If you are using a regular user (not root):

```bash
ssh user@213.199.54.49
```

---

### 2. Install Git (if not already installed)

```bash
sudo apt update
sudo apt install git -y
```

---

### 3. Clone this repository

```bash
git clone https://github.com/go2ismail/how-to-install-docker.git
```

Navigate into the cloned folder:

```bash
cd how-to-install-docker
```

---

### 4. Run the installation script

Make the script executable and run it with **sudo**:

```bash
chmod +x install_docker.sh
sudo ./install_docker.sh
```

The script will automatically perform the following steps:

1. Update package list
2. Install prerequisites (`ca-certificates`, `curl`, `gnupg`, `lsb-release`)
3. Add Docker's official GPG key
4. Set up the Docker stable repository
5. Install Docker Engine, containerd, and Docker Compose plugin
6. Verify installed versions
7. Test with the `hello-world` container

> ⚠️ **Note:** The script does **NOT** add your user to the `docker` group. Every Docker command **must** be prefixed with `sudo`.

---

### 5. Verify the installation

After the script finishes, you can double-check with the following commands:

#### Check Docker version

```bash
sudo docker --version
```

Expected output: `Docker version 27.1.1, build ...`

#### Check Docker Compose version

```bash
sudo docker compose version
```

Expected output: `Docker Compose version v2.29.2`

#### Run a test container

```bash
sudo docker run hello-world
```

If successful, you will see a welcome message from Docker.

---

## 10 Common Docker Commands

Here are 10 frequently used Docker commands:

| No | Command | Description |
|----|---------|-------------|
| 1 | `sudo docker ps` | List running containers |
| 2 | `sudo docker ps -a` | List all containers (including stopped) |
| 3 | `sudo docker images` | List locally stored images |
| 4 | `sudo docker pull <image>` | Download an image from Docker Hub (e.g. `sudo docker pull nginx`) |
| 5 | `sudo docker run <image>` | Run a container from an image (e.g. `sudo docker run -d -p 80:80 nginx`) |
| 6 | `sudo docker stop <container_id>` | Stop a running container |
| 7 | `sudo docker rm <container_id>` | Remove a container (must be stopped first) |
| 8 | `sudo docker rmi <image_id>` | Remove an image from local storage |
| 9 | `sudo docker logs <container_id>` | View log output of a container |
| 10 | `sudo docker exec -it <container_id> bash` | Open an interactive shell inside a running container |

---

## Quick Usage Example

Run Nginx on port 80:

```bash
sudo docker run -d --name web-nginx -p 80:80 nginx
```

List running containers:

```bash
sudo docker ps
```

Stop and remove the container:

```bash
sudo docker stop web-nginx
sudo docker rm web-nginx
```

---

## License

MIT