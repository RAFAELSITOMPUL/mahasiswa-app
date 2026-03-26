@echo off
chcp 65001 >nul
color 0B
title Fix Storage - Sistem Manajemen Mahasiswa

echo.
echo  ╔══════════════════════════════════════════════════════╗
echo  ║   FIX STORAGE ^& SETUP - Laravel Mahasiswa App       ║
echo  ╚══════════════════════════════════════════════════════╝
echo.

echo [1] Membuat folder storage yang dibutuhkan...
if not exist "storage\framework\views"        mkdir "storage\framework\views"
if not exist "storage\framework\cache\data"   mkdir "storage\framework\cache\data"
if not exist "storage\framework\sessions"     mkdir "storage\framework\sessions"
if not exist "storage\framework\testing"      mkdir "storage\framework\testing"
if not exist "storage\app\public\photos"      mkdir "storage\app\public\photos"
if not exist "storage\app\public\avatars"     mkdir "storage\app\public\avatars"
if not exist "storage\app\private"            mkdir "storage\app\private"
if not exist "storage\logs"                   mkdir "storage\logs"
if not exist "bootstrap\cache"                mkdir "bootstrap\cache"
if not exist "resources\views"                mkdir "resources\views"
echo   OK - Semua folder dibuat

echo.
echo [2] Memeriksa file .env...
if not exist ".env" (
    if exist ".env.example" (
        copy ".env.example" ".env" >nul
        echo   OK - .env berhasil dibuat dari .env.example
    ) else (
        echo   ERROR - .env.example tidak ditemukan!
        pause & exit /b 1
    )
) else (
    echo   OK - .env sudah ada
)

echo.
echo [3] Generate application key...
php artisan key:generate --ansi
if ERRORLEVEL 1 (
    echo   ERROR saat generate key!
    pause & exit /b 1
)

echo.
echo [4] Publish package configs...
php artisan package:discover --ansi 2>nul
echo   OK

echo.
echo [5] Jalankan migrasi database...
echo.
echo  *** PASTIKAN MySQL sudah berjalan di XAMPP! ***
echo  *** Database sudah dibuat di phpMyAdmin!    ***
echo.
php artisan migrate --seed --ansi
if ERRORLEVEL 1 (
    echo.
    echo   ERROR saat migrasi! Pastikan:
    echo   1. XAMPP MySQL sudah aktif (hijau)
    echo   2. Database 'mahasiswa_db' sudah dibuat di phpMyAdmin
    echo   3. Username/password di .env sudah benar
    echo.
    pause & exit /b 1
)

echo.
echo [6] Membuat storage link...
php artisan storage:link --ansi

echo.
echo [7] Clear semua cache...
php artisan config:clear
php artisan view:clear
php artisan route:clear

echo.
echo  ╔══════════════════════════════════════════════════════╗
echo  ║   SETUP SELESAI!                                    ║
echo  ╚══════════════════════════════════════════════════════╝
echo.
echo   Jalankan server:
echo     php artisan serve
echo.
echo   Akses: http://localhost:8000/admin
echo.
echo   Login:
echo     admin@gmail.com  /  password
echo     user@gmail.com   /  password
echo.
pause
