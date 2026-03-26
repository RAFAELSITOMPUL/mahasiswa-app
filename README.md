# 🎓 Sistem Manajemen Mahasiswa
### Laravel 12 + Filament 3

---

## 📋 Fitur
- Dashboard dengan statistik (total, aktif, lulus, IPK rata-rata)
- Grafik mahasiswa per jurusan
- CRUD Mahasiswa lengkap (NIM, nama, jurusan, IPK, foto, dll)
- CRUD User dengan manajemen role (admin/user)
- Filter, search, sort di semua tabel
- Soft delete mahasiswa
- Upload foto mahasiswa & avatar user
- Export data mahasiswa
- Akses admin-only untuk manajemen user

---

## ⚙️ Persyaratan
- PHP >= 8.2
- Composer
- MySQL / MariaDB
- XAMPP (atau server lokal lainnya)
- Node.js (opsional, untuk asset)

---

## 🚀 Cara Instalasi

### 1. Ekstrak project
Ekstrak folder `mahasiswa-app` ke direktori yang diinginkan (misal: `C:\xampp\htdocs\`).

### 2. Install dependencies
```bash
cd mahasiswa-app
composer install
```

### 3. Buat file .env
```bash
cp .env.example .env
php artisan key:generate
```

### 4. Konfigurasi database
Buka `.env` dan sesuaikan:
```env
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=mahasiswa_db
DB_USERNAME=root
DB_PASSWORD=
```

Buat database `mahasiswa_db` di phpMyAdmin.

### 5. Jalankan migrasi & seeder
```bash
php artisan migrate --seed
```

### 6. Buat storage link
```bash
php artisan storage:link
```

### 7. Jalankan server
```bash
php artisan serve
```

### ✅ Alternatif: Jalankan fix-storage.bat (Windows)
Double-click file `fix-storage.bat` — otomatis menjalankan semua langkah di atas.

---

## 🔑 Akun Default

| Role  | Email              | Password |
|-------|--------------------|----------|
| Admin | admin@gmail.com    | password |
| User  | user@gmail.com     | password |

---

## 🌐 Akses
- **Panel Admin**: http://localhost:8000/admin
- **Root**: http://localhost:8000 → redirect ke /admin

---

## 📁 Struktur Penting

```
mahasiswa-app/
├── app/
│   ├── Models/
│   │   ├── User.php
│   │   └── Mahasiswa.php
│   ├── Filament/
│   │   ├── Resources/
│   │   │   ├── MahasiswaResource.php
│   │   │   └── UserResource.php
│   │   ├── Widgets/
│   │   │   ├── StatsOverviewWidget.php
│   │   │   ├── MahasiswaChartWidget.php
│   │   │   └── LatestMahasiswaWidget.php
│   │   └── Exports/
│   │       └── MahasiswaExporter.php
│   └── Providers/
│       └── Filament/
│           └── AdminPanelProvider.php
├── database/
│   ├── migrations/
│   ├── seeders/
│   └── factories/
└── routes/
    ├── web.php
    └── console.php
```

---

## ❗ Troubleshooting

**Error: storage tidak ditemukan**
```bash
php artisan storage:link
```

**Error: key not set**
```bash
php artisan key:generate
```

**Error: class not found**
```bash
composer dump-autoload
```

**Cache masalah**
```bash
php artisan config:clear
php artisan cache:clear
php artisan view:clear
```
