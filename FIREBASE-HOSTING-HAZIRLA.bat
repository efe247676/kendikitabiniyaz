@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo Firebase aracını kurup Hosting hazırlığını başlatıyorum.
echo Bu işlem siteyi yayımlamaz.
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js bulunamadı. Önce Node.js kurup bu dosyayı yeniden aç.
  pause
  exit /b 1
)
call npm install -g firebase-tools
if errorlevel 1 (
  echo Firebase aracı kurulamadı. Hata bilgisini kontrol et.
  pause
  exit /b 1
)
echo Simdi Firebase hesabina giris yapiliyor...
call firebase login
if errorlevel 1 (
  echo Firebase giriş işlemi tamamlanamadı.
  pause
  exit /b 1
)
echo Simdi firebase init hosting ayarlari aciliyor...
call firebase init hosting --project kendikitabiniyaz-d2264
if errorlevel 1 (
  echo Hosting hazırlığı tamamlanamadı. Hata bilgisini kontrol et.
  pause
  exit /b 1
)
echo Hosting ayarları hazır. Site yayımlanmadı.
pause
