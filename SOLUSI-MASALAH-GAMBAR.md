# 🔧 Solusi Masalah Gambar Tidak Muncul di GitHub Pages

## 📋 Ringkasan Masalah

**Gejala:**
- Website berfungsi normal di lokal (localhost)
- Setelah deploy ke GitHub Pages, gambar tidak muncul
- Console browser menunjukkan error 404 untuk file gambar

**Penyebab:**
1. ❌ Folder `images/` tidak ter-commit/ter-push ke GitHub
2. ❌ Repository lokal belum diinisialisasi dengan Git
3. ⚠️ Server GitHub Pages case-sensitive (membedakan huruf besar/kecil)

## ✅ Status Saat Ini

Setelah pengecekan:
- ✅ Semua path gambar di HTML sudah BENAR
- ✅ Semua 7 file gambar ada di folder lokal
- ✅ Nama file sudah sesuai (termasuk huruf besar/kecil)
- ❌ Repository Git belum diinisialisasi (folder .git tidak ada)

## 🚀 Solusi Lengkap

### Langkah 1: Install Git (jika belum)

1. Download Git dari: https://git-scm.com/download/win
2. Install dengan setting default
3. Restart Command Prompt/PowerShell

### Langkah 2: Inisialisasi Git Repository

Buka PowerShell atau Command Prompt di folder website ini, lalu jalankan:

```bash
git init
```

### Langkah 3: Tambahkan Semua File

```bash
git add .
```

**PENTING:** Perintah ini akan menambahkan:
- Semua file HTML
- File CSS dan JS
- **Folder images/ beserta semua isinya** ✅

### Langkah 4: Commit File

```bash
git commit -m "Initial commit - website sejarah Indonesia dengan gambar"
```

### Langkah 5: Hubungkan dengan GitHub

Jika sudah punya repository di GitHub:

```bash
git remote add origin https://github.com/USERNAME/NAMA-REPO.git
```

Ganti:
- `USERNAME` dengan username GitHub Anda
- `NAMA-REPO` dengan nama repository Anda

### Langkah 6: Push ke GitHub

```bash
git branch -M main
git push -u origin main
```

### Langkah 7: Verifikasi di GitHub

1. Buka repository di GitHub
2. Pastikan folder `images/` terlihat
3. Klik folder `images/`
4. Pastikan 7 file gambar ada di sana:
   - 1998.jpg
   - 1301184ilustrasi-rupiah-dollar-AS780x390.jpg
   - 83ea98681b495348080fc10a50bc179f.avif
   - Kebijakan-Habibie-Meningkatkan-Pertumbuhan-Ekonomi-Positif.jpg
   - High-interest-debt.webp
   - 670c838e62956.jpg
   - kerja.jpg

### Langkah 8: Aktifkan GitHub Pages

1. Di repository GitHub, klik **Settings**
2. Scroll ke **Pages** (menu kiri)
3. Di **Source**, pilih branch `main` dan folder `/ (root)`
4. Klik **Save**
5. Tunggu 2-5 menit
6. Website akan tersedia di: `https://USERNAME.github.io/NAMA-REPO/`

## 🧪 Testing

### Test Lokal

1. Buka file `test-gambar.html` di browser
2. Pastikan semua 7 gambar muncul dengan status "✅ Berhasil dimuat"

### Test Setelah Deploy

1. Buka website yang sudah di-deploy
2. Tekan F12 untuk membuka Developer Tools
3. Lihat tab Console
4. Jika ada error 404, catat nama file yang error
5. Periksa apakah file tersebut ada di GitHub

## 📝 Checklist Sebelum Deploy

- [ ] Git sudah terinstall
- [ ] Repository sudah diinisialisasi (`git init`)
- [ ] Semua file sudah di-add (`git add .`)
- [ ] Sudah commit (`git commit -m "..."`)
- [ ] Sudah push ke GitHub (`git push`)
- [ ] Folder `images/` terlihat di GitHub
- [ ] Semua 7 file gambar ada di folder `images/` di GitHub
- [ ] GitHub Pages sudah diaktifkan
- [ ] Website sudah diakses dan gambar muncul

## 🔍 Troubleshooting

### Masalah: Git tidak dikenali

**Solusi:**
1. Install Git dari https://git-scm.com/download/win
2. Restart PowerShell/Command Prompt
3. Coba lagi

### Masalah: Folder images tidak muncul di GitHub

**Solusi:**
```bash
git add images/
git commit -m "Add images folder"
git push
```

### Masalah: Gambar masih 404 setelah push

**Solusi:**
1. Periksa nama file di Console error
2. Bandingkan dengan nama file di GitHub
3. Pastikan huruf besar/kecil sama persis
4. Jika berbeda, rename file dan push lagi

### Masalah: Push ditolak (rejected)

**Solusi:**
```bash
git pull origin main --rebase
git push origin main
```

## 📞 Bantuan Lebih Lanjut

Jika masih ada masalah:

1. **Cek file yang sudah dibuat:**
   - `CARA-DEPLOY.md` - Panduan deploy lengkap
   - `CHECKLIST-GAMBAR.md` - Daftar gambar yang digunakan
   - `test-gambar.html` - Test gambar di browser
   - `cek-file.ps1` - Script cek file gambar

2. **Jalankan script cek:**
   ```bash
   powershell -ExecutionPolicy Bypass -File cek-file.ps1
   ```

3. **Hubungi:**
   - Aina Mardia: @aiainaaaaa24
   - Naila Nurul: @nailanrlmh_

## 🎯 Kesimpulan

**Masalah utama:** Folder `images/` belum ter-commit ke GitHub karena repository Git belum diinisialisasi.

**Solusi:** Ikuti Langkah 1-8 di atas untuk menginisialisasi Git, commit semua file termasuk folder images, dan push ke GitHub.

Setelah itu, gambar akan muncul dengan normal di GitHub Pages! ✅
