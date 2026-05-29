# Script untuk mengecek semua file gambar yang dibutuhkan

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "CEK FILE GAMBAR WEBSITE SEJARAH" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Daftar file gambar yang dibutuhkan
$requiredImages = @(
    "1998.jpg",
    "1301184ilustrasi-rupiah-dollar-AS780x390.jpg",
    "83ea98681b495348080fc10a50bc179f.avif",
    "Kebijakan-Habibie-Meningkatkan-Pertumbuhan-Ekonomi-Positif.jpg",
    "High-interest-debt.webp",
    "670c838e62956.jpg",
    "kerja.jpg"
)

$imagesPath = "images"
$allFound = $true

Write-Host "Mengecek file gambar di folder '$imagesPath'..." -ForegroundColor Yellow
Write-Host ""

foreach ($image in $requiredImages) {
    $fullPath = Join-Path $imagesPath $image
    if (Test-Path $fullPath) {
        Write-Host "[OK] $image" -ForegroundColor Green
    } else {
        Write-Host "[TIDAK DITEMUKAN] $image" -ForegroundColor Red
        $allFound = $false
    }
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan

if ($allFound) {
    Write-Host "SEMUA FILE GAMBAR DITEMUKAN!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Langkah selanjutnya:" -ForegroundColor Yellow
    Write-Host "1. Pastikan Git sudah terinstall" -ForegroundColor White
    Write-Host "2. Jalankan: git init" -ForegroundColor White
    Write-Host "3. Jalankan: git add ." -ForegroundColor White
    Write-Host "4. Jalankan: git commit -m 'Initial commit'" -ForegroundColor White
    Write-Host "5. Push ke GitHub" -ForegroundColor White
    Write-Host ""
    Write-Host "Lihat file CARA-DEPLOY.md untuk panduan lengkap" -ForegroundColor Cyan
} else {
    Write-Host "ADA FILE GAMBAR YANG HILANG!" -ForegroundColor Red
    Write-Host "Pastikan semua file gambar ada di folder 'images/'" -ForegroundColor Yellow
}

Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Tekan Enter untuk keluar..."
Read-Host
