@echo off
setlocal
cd /d "%~dp0"

where node >nul 2>nul
if errorlevel 1 (
  echo Once Node.js kurman gerekiyor: https://nodejs.org/
  pause
  exit /b 1
)

echo Cloudflare hesabina giris aciliyor...
npx wrangler login
if errorlevel 1 (
  echo Cloudflare girisi tamamlanamadi. Hata mesajini kontrol et.
  pause
  exit /b 1
)

echo Yapay zeka API sunucusu kendikitabiniyaz.com/api adresine baglaniyor.
echo Bu adim yalnizca API sunucusunu yayina alir; Firebase ana sayfasini degistirmez.
npx wrangler deploy
if errorlevel 1 (
  echo Yayin basarisiz. Ekrandaki hata mesajini bana gonderebilirsin.
  pause
  exit /b 1
)

echo Tamamlandi. Siteyi acip Google veya e-posta hesabinla girerek yapay zekayi dene.
pause
