# How To Install Docker

Repositori ini berisi script otomatis untuk instalasi **Docker Engine** + **Docker Compose** di **Ubuntu VPS**.

> **Repo URL:** https://github.com/go2ismail/how-to-install-docker.git

---

## Prasyarat

- Ubuntu VPS (20.04 / 22.04 / 24.04)
- Akses **root** atau user dengan hak **sudo**
- Koneksi internet

---

## Langkah-Langkah

### 1. Login ke VPS

SSH ke server menggunakan IP berikut:

```bash
ssh root@213.199.54.49
```

Jika Anda menggunakan user biasa (bukan root), gunakan:

```bash
ssh user@213.199.54.49
```

---

### 2. Install Git (jika belum ada)

```bash
sudo apt update
sudo apt install git -y
```

---

### 3. Clone repositori ini

```bash
git clone https://github.com/go2ismail/how-to-install-docker.git
```

Masuk ke folder hasil clone:

```bash
cd how-to-install-docker
```

---

### 4. Jalankan script instalasi

Beri izin eksekusi lalu jalankan dengan **sudo**:

```bash
chmod +x install_docker.sh
sudo ./install_docker.sh
```

Script akan melakukan semua langkah berikut secara otomatis:

1. Update package list
2. Install prerequisite (`ca-certificates`, `curl`, `gnupg`, `lsb-release`)
3. Tambah GPG key resmi Docker
4. Setup repository Docker stable
5. Install Docker Engine, containerd, Docker Compose plugin
6. Verifikasi versi yang terinstall
7. Test dengan container `hello-world`

> ⚠️ **Catatan:** Script tidak menambahkan user ke grup `docker`. Setiap perintah Docker **harus** menggunakan `sudo`.

---

### 5. Verifikasi instalasi

Setelah script selesai, Anda bisa cek kembali dengan perintah berikut:

#### Cek versi Docker

```bash
sudo docker --version
```

Contoh output: `Docker version 27.1.1, build ...`

#### Cek versi Docker Compose

```bash
sudo docker compose version
```

Contoh output: `Docker Compose version v2.29.2`

#### Test jalan container

```bash
sudo docker run hello-world
```

Jika berhasil, akan muncul pesan selamat datang dari Docker.

---

## 10 Perintah Docker Umum

Berikut 10 perintah Docker yang sering digunakan:

| No | Perintah | Deskripsi |
|----|----------|-----------|
| 1 | `sudo docker ps` | Menampilkan container yang sedang berjalan |
| 2 | `sudo docker ps -a` | Menampilkan semua container (termasuk yang berhenti) |
| 3 | `sudo docker images` | Menampilkan daftar image yang tersimpan lokal |
| 4 | `sudo docker pull <image>` | Mendownload image dari Docker Hub (contoh: `sudo docker pull nginx`) |
| 5 | `sudo docker run <image>` | Menjalankan container dari image (contoh: `sudo docker run -d -p 80:80 nginx`) |
| 6 | `sudo docker stop <container_id>` | Menghentikan container yang sedang berjalan |
| 7 | `sudo docker rm <container_id>` | Menghapus container (container harus berhenti dulu) |
| 8 | `sudo docker rmi <image_id>` | Menghapus image dari penyimpanan lokal |
| 9 | `sudo docker logs <container_id>` | Melihat log output dari sebuah container |
| 10 | `sudo docker exec -it <container_id> bash` | Masuk ke dalam container yang sedang berjalan (mode interaktif) |

---

## Contoh Penggunaan Singkat

Menjalankan Nginx di port 80:

```bash
sudo docker run -d --name web-nginx -p 80:80 nginx
```

Melihat container berjalan:

```bash
sudo docker ps
```

Menghentikan dan menghapus container:

```bash
sudo docker stop web-nginx
sudo docker rm web-nginx
```

---

## Lisensi

MIT
