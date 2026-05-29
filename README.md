# Website Sejarah Indonesia - Era Reformasi

Website pembelajaran tentang kebijakan pemerintah dalam mengatasi krisis ekonomi di Era Reformasi.

## Struktur Folder

```
website Sejarah/
├── index.html                          # Halaman beranda
├── latar-belakang.html                 # Bab 1
├── menstabilkan-nilai-rupiah.html      # Bab 2
├── kerja-sama-imf.html                 # Bab 3
├── reformasi-perbankan.html            # Bab 4
├── pengendalian-inflasi.html           # Bab 5
├── program-bantuan-sosial.html         # Bab 6
├── membuka-lapangan-kerja.html         # Bab 7
├── styles.css                          # File CSS
├── script.js                           # File JavaScript
└── images/                             # Folder gambar
    ├── 1998.jpg
    ├── 1301184ilustrasi-rupiah-dollar-AS780x390.jpg
    ├── 83ea98681b495348080fc10a50bc179f.avif
    ├── Kebijakan-Habibie-Meningkatkan-Pertumbuhan-Ekonomi-Positif.jpg
    ├── High-interest-debt.webp
    ├── 670c838e62956.jpg
    └── kerja.jpg
```

## Cara Deploy ke GitHub Pages

1. Pastikan semua file sudah di-commit ke repository
2. **PENTING:** Pastikan folder `images/` beserta semua isinya ikut ter-commit
3. Push ke GitHub
4. Aktifkan GitHub Pages di Settings > Pages
5. Pilih branch yang akan di-deploy (biasanya `main` atau `master`)

## Troubleshooting

### Gambar tidak muncul setelah deploy

Jika gambar tidak muncul setelah deploy ke GitHub Pages:

1. **Periksa folder images sudah ter-commit:**
   ```bash
   git status
   git add images/
   git commit -m "Add images folder"
   git push
   ```

2. **Periksa case-sensitivity:**
   - GitHub Pages berjalan di Linux yang case-sensitive
   - Pastikan nama file di HTML sama persis dengan nama file di folder
   - Contoh: `images/High-interest-debt.webp` (bukan `images/high-interest-debt.webp`)

3. **Periksa path relatif:**
   - Semua path gambar menggunakan `images/namafile.jpg`
   - Jangan gunakan path absolut seperti `/images/` atau `C:/Users/...`

## Anggota Kelompok

1. Aina Mardia Ramadhani (04)
2. Naila Nurul Maghfiroh (27)

## Mata Pelajaran

Sejarah Indonesia
