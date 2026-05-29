# Cara Deploy Website ke GitHub Pages

## Masalah yang Terjadi

Gambar tidak muncul saat website di-deploy ke GitHub Pages karena:
- Folder `images/` mungkin tidak ikut ter-upload ke GitHub
- Server GitHub Pages case-sensitive (membedakan huruf besar/kecil)

## Solusi: Langkah-langkah Deploy yang Benar

### 1. Install Git (jika belum)

Download dan install Git dari: https://git-scm.com/download/win

### 2. Inisialisasi Repository Git

Buka Command Prompt atau PowerShell di folder website ini, lalu jalankan:

```bash
git init
```

### 3. Tambahkan Semua File ke Git

```bash
git add .
```

**PENTING:** Perintah ini akan menambahkan SEMUA file termasuk folder `images/`

### 4. Commit File

```bash
git commit -m "Initial commit - website sejarah Indonesia"
```

### 5. Hubungkan dengan Repository GitHub

Jika sudah punya repository di GitHub:

```bash
git remote add origin https://github.com/USERNAME/NAMA-REPO.git
```

Ganti `USERNAME` dengan username GitHub Anda dan `NAMA-REPO` dengan nama repository Anda.

### 6. Push ke GitHub

```bash
git branch -M main
git push -u origin main
```

### 7. Aktifkan GitHub Pages

1. Buka repository di GitHub
2. Klik **Settings**
3. Scroll ke bagian **Pages** (di menu sebelah kiri)
4. Di bagian **Source**, pilih branch `main` dan folder `/ (root)`
5. Klik **Save**
6. Tunggu beberapa menit, website akan tersedia di: `https://USERNAME.github.io/NAMA-REPO/`

## Cara Update Website Setelah Deploy

Setiap kali ada perubahan:

```bash
git add .
git commit -m "Deskripsi perubahan"
git push
```

## Verifikasi Folder Images Sudah Ter-commit

Untuk memastikan folder images sudah ter-commit:

```bash
git ls-files images/
```

Perintah ini akan menampilkan semua file di folder images yang sudah ter-commit.

Jika tidak ada output, berarti folder images belum ter-commit. Ulangi langkah 3-6.

## Troubleshooting

### Gambar masih tidak muncul setelah deploy

1. **Periksa Console Browser:**
   - Buka website yang sudah di-deploy
   - Tekan F12 untuk membuka Developer Tools
   - Lihat tab Console untuk error 404
   - Catat nama file yang error

2. **Periksa Nama File:**
   - Pastikan nama file di HTML sama persis dengan nama file di folder
   - Perhatikan huruf besar/kecil
   - Contoh yang BENAR: `images/High-interest-debt.webp`
   - Contoh yang SALAH: `images/high-interest-debt.webp`

3. **Periksa File Ada di GitHub:**
   - Buka repository di GitHub
   - Klik folder `images/`
   - Pastikan semua file gambar ada di sana

### Git tidak dikenali

Jika muncul error "git is not recognized":
1. Install Git dari https://git-scm.com/download/win
2. Restart Command Prompt/PowerShell setelah install
3. Coba lagi

## Kontak

Jika masih ada masalah, hubungi:
- Aina Mardia Ramadhani: @aiainaaaaa24
- Naila Nurul Maghfiroh: @nailanrlmh_
