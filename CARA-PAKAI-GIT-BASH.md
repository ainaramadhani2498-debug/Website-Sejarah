# 🚀 Cara Menggunakan Git Bash untuk Deploy Website

## Masalah
PowerShell tidak mengenali perintah `git` setelah instalasi.

## Solusi: Gunakan Git Bash

### Langkah 1: Buka Git Bash

**Cara 1 (Paling Mudah):**
1. Buka folder website di File Explorer
2. Klik kanan di area kosong dalam folder
3. Pilih **"Git Bash Here"**

**Cara 2:**
1. Cari "Git Bash" di Start Menu
2. Buka Git Bash
3. Navigasi ke folder website:
   ```bash
   cd "/c/Users/Aina Mardia/OneDrive/PPLG/website Sejarah"
   ```

### Langkah 2: Verifikasi Git Terinstall

Ketik di Git Bash:
```bash
git --version
```

Jika muncul versi Git (contoh: `git version 2.43.0`), berarti Git sudah siap! ✅

### Langkah 3: Inisialisasi Repository

```bash
git init
```

Output yang diharapkan:
```
Initialized empty Git repository in /c/Users/Aina Mardia/OneDrive/PPLG/website Sejarah/.git/
```

### Langkah 4: Tambahkan Semua File

```bash
git add .
```

**PENTING:** Perintah ini akan menambahkan:
- Semua file HTML
- File CSS dan JS
- **Folder images/ beserta semua isinya** ✅

### Langkah 5: Commit File

```bash
git commit -m "Initial commit - website sejarah Indonesia dengan gambar"
```

Output yang diharapkan:
```
[main (root-commit) abc1234] Initial commit - website sejarah Indonesia dengan gambar
 XX files changed, XXX insertions(+)
 create mode 100644 index.html
 create mode 100644 images/1998.jpg
 ...
```

### Langkah 6: Cek Status (Opsional)

Untuk memastikan semua file ter-commit:
```bash
git status
```

Untuk melihat file yang ter-commit:
```bash
git ls-files
```

Pastikan folder `images/` dan semua file di dalamnya muncul!

### Langkah 7: Hubungkan dengan GitHub

**Jika repository GitHub sudah ada:**
```bash
git remote add origin https://github.com/USERNAME/NAMA-REPO.git
```

**Ganti:**
- `USERNAME` dengan username GitHub Anda
- `NAMA-REPO` dengan nama repository Anda

**Contoh:**
```bash
git remote add origin https://github.com/ainamardia/website-sejarah.git
```

### Langkah 8: Push ke GitHub

```bash
git branch -M main
git push -u origin main
```

**Jika diminta login:**
- Masukkan username GitHub Anda
- Untuk password, gunakan **Personal Access Token** (bukan password biasa)

**Cara membuat Personal Access Token:**
1. Buka GitHub → Settings → Developer settings
2. Personal access tokens → Tokens (classic)
3. Generate new token
4. Pilih scope: `repo` (full control)
5. Copy token dan simpan (tidak bisa dilihat lagi!)
6. Paste token saat diminta password di Git Bash

### Langkah 9: Verifikasi di GitHub

1. Buka repository di GitHub
2. Refresh halaman
3. Pastikan folder `images/` terlihat
4. Klik folder `images/`
5. Pastikan 7 file gambar ada di sana:
   - ✅ 1998.jpg
   - ✅ 1301184ilustrasi-rupiah-dollar-AS780x390.jpg
   - ✅ 83ea98681b495348080fc10a50bc179f.avif
   - ✅ Kebijakan-Habibie-Meningkatkan-Pertumbuhan-Ekonomi-Positif.jpg
   - ✅ High-interest-debt.webp
   - ✅ 670c838e62956.jpg
   - ✅ kerja.jpg

### Langkah 10: Aktifkan GitHub Pages

1. Di repository GitHub, klik **Settings**
2. Scroll ke **Pages** (menu kiri)
3. Di **Source**, pilih:
   - Branch: `main`
   - Folder: `/ (root)`
4. Klik **Save**
5. Tunggu 2-5 menit
6. Website akan tersedia di: `https://USERNAME.github.io/NAMA-REPO/`

## 🎉 Selesai!

Buka website Anda di GitHub Pages, gambar seharusnya sudah muncul!

## 🔍 Troubleshooting

### Error: "fatal: not a git repository"
**Solusi:** Pastikan Anda sudah menjalankan `git init`

### Error: "remote origin already exists"
**Solusi:** 
```bash
git remote remove origin
git remote add origin https://github.com/USERNAME/NAMA-REPO.git
```

### Error: "failed to push some refs"
**Solusi:**
```bash
git pull origin main --rebase
git push origin main
```

### Folder images tidak muncul di GitHub
**Solusi:**
```bash
git add images/
git commit -m "Add images folder"
git push
```

### Lupa Personal Access Token
**Solusi:** Buat token baru di GitHub Settings → Developer settings

## 📝 Perintah Git Berguna

```bash
# Cek status
git status

# Lihat file yang ter-commit
git ls-files

# Lihat history commit
git log --oneline

# Lihat remote repository
git remote -v

# Update dari GitHub
git pull

# Push perubahan baru
git add .
git commit -m "Deskripsi perubahan"
git push
```

## 💡 Tips

1. **Selalu gunakan Git Bash** untuk perintah Git di Windows
2. **Commit secara berkala** setiap ada perubahan
3. **Gunakan pesan commit yang jelas** (contoh: "Perbaiki typo di halaman IMF")
4. **Backup Personal Access Token** di tempat aman

## 📞 Bantuan

Jika masih ada masalah:
- Aina Mardia: @aiainaaaaa24
- Naila Nurul: @nailanrlmh_

---

**Semoga berhasil! 🚀**
