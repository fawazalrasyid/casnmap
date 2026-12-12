@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion
title CASNMap - Peta Formasi CASN 2026
cd /d "%~dp0"

echo.
echo ============================================================
echo   CASNMap - Peta Interaktif Formasi CASN (CPNS ^& PPPK) 2026
echo ============================================================
echo.

:: 1. Cek apakah Node.js sudah terpasang
where node >nul 2>&1
if errorlevel 1 (
    echo [!] Node.js belum terpasang di laptop/PC Anda.
    echo.
    echo Cara pasang ^(cukup 1 kali^):
    echo   1. Download Node.js versi 22 atau terbaru di: https://nodejs.org
    echo   2. Klik 2x file installer-nya, lalu klik Next sampai selesai.
    echo   3. Setelah selesai, klik 2x file MULAI-WINDOWS.bat ini lagi.
    echo.
    set /p OPEN_NODE="Tekan Y lalu Enter untuk membuka halaman download Node.js sekarang [Y/T]: "
    if /i "!OPEN_NODE!"=="Y" start "" "https://nodejs.org/en/download"
    pause
    exit /b 1
)

:: 2. Cek versi minimal Node.js >= 22
for /f "tokens=1 delims=v." %%a in ('node -v') do set NODE_MAJOR=%%a
if !NODE_MAJOR! LSS 22 (
    for /f "delims=" %%v in ('node -v') do set NODE_FULL=%%v
    echo [!] Versi Node.js Anda saat ini ^(!NODE_FULL!^) masih versi lama.
    echo     CASNMap membutuhkan Node.js versi 22 atau lebih baru.
    echo.
    echo Silakan update Node.js di: https://nodejs.org/en/download
    echo Lalu jalankan ulang file MULAI-WINDOWS.bat ini.
    echo.
    pause
    exit /b 1
)

:: 3. Install dependensi otomatis (hanya saat pertama kali dijalankan)
if not exist "node_modules" (
    echo [1/3] Menyiapkan komponen aplikasi untuk pertama kali...
    echo       Mohon tunggu sekitar 1-2 menit ^(butuh koneksi internet^).
    echo.
    call npm install
    if errorlevel 1 (
        echo.
        echo [!] Gagal menyiapkan komponen aplikasi. Pastikan internet lancar lalu coba lagi.
        pause
        exit /b 1
    )
    echo.
) else (
    echo [1/3] Komponen aplikasi sudah siap.
)

:: 4. Tarik data live resmi SSCASN BKN jika database belum ada
if not exist "data\casnmap.db" (
    echo [2/3] Mengambil 30.000+ data formasi resmi SSCASN BKN 2026...
    echo       Mohon tunggu sekitar 15 detik.
    echo.
    call npm run sync:sscasn
    if errorlevel 1 (
        echo.
        echo [!] Portal BKN sedang tidak dapat dijangkau. Menggunakan data contoh offline...
        call npm run db:seed
    )
    echo.
) else (
    echo [2/3] Database formasi sudah tersedia ^(akan otomatis diperbarui di aplikasi^).
)

:: 5. Buka browser otomatis begitu server siap & jalankan CASNMap
echo.
echo [3/3] Menjalankan CASNMap...
echo.
echo   Browser akan terbuka otomatis ke: http://localhost:3000
echo.
echo   PENTING:
echo   - JANGAN TUTUP jendela hitam ini selama Anda menggunakan CASNMap.
echo   - Jika browser belum terbuka otomatis, buka Chrome/Edge lalu ketik:
echo     http://localhost:3000
echo   - Jika sudah selesai memakai aplikasi, cukup tutup jendela ini.
echo.

start "" /b powershell -NoProfile -WindowStyle Hidden -Command "for ($i=0; $i -lt 45; $i++) { Start-Sleep -Seconds 1; try { $c = New-Object Net.Sockets.TcpClient('127.0.0.1', 3000); $c.Close(); Start-Process 'http://localhost:3000'; break } catch {} }"

call npm run dev
if errorlevel 1 (
    echo.
    echo [!] Aplikasi berhenti karena terjadi kendala.
    pause
)
