<?php

namespace Database\Seeders;

use App\Models\Mahasiswa;
use Illuminate\Database\Seeder;

class MahasiswaSeeder extends Seeder
{
    public function run(): void
    {
        // Data mahasiswa manual
        $data = [
            [
                'nim'           => '2021110001',
                'nama'          => 'Budi Santoso',
                'email'         => 'budi.santoso@mahasiswa.ac.id',
                'no_hp'         => '081234567890',
                'jurusan'       => 'Teknik Informatika',
                'prodi'         => 'Teknik Informatika',
                'angkatan'      => 2021,
                'semester'      => 7,
                'ipk'           => 3.75,
                'status'        => 'aktif',
                'jenis_kelamin' => 'L',
                'tempat_lahir'  => 'Jakarta',
                'tanggal_lahir' => '2001-05-15',
                'alamat'        => 'Jl. Merdeka No. 10, Jakarta',
            ],
            [
                'nim'           => '2021110002',
                'nama'          => 'Siti Rahayu',
                'email'         => 'siti.rahayu@mahasiswa.ac.id',
                'no_hp'         => '082345678901',
                'jurusan'       => 'Sistem Informasi',
                'prodi'         => 'Sistem Informasi',
                'angkatan'      => 2021,
                'semester'      => 7,
                'ipk'           => 3.90,
                'status'        => 'aktif',
                'jenis_kelamin' => 'P',
                'tempat_lahir'  => 'Bandung',
                'tanggal_lahir' => '2001-08-20',
                'alamat'        => 'Jl. Sudirman No. 5, Bandung',
            ],
            [
                'nim'           => '2022110001',
                'nama'          => 'Ahmad Fauzi',
                'email'         => 'ahmad.fauzi@mahasiswa.ac.id',
                'no_hp'         => '083456789012',
                'jurusan'       => 'Teknik Informatika',
                'prodi'         => 'Teknik Informatika',
                'angkatan'      => 2022,
                'semester'      => 5,
                'ipk'           => 3.50,
                'status'        => 'aktif',
                'jenis_kelamin' => 'L',
                'tempat_lahir'  => 'Surabaya',
                'tanggal_lahir' => '2002-03-10',
                'alamat'        => 'Jl. Pahlawan No. 20, Surabaya',
            ],
            [
                'nim'           => '2020110001',
                'nama'          => 'Dewi Anggraini',
                'email'         => 'dewi.anggraini@mahasiswa.ac.id',
                'no_hp'         => '084567890123',
                'jurusan'       => 'Manajemen',
                'prodi'         => 'Manajemen',
                'angkatan'      => 2020,
                'semester'      => 8,
                'ipk'           => 3.60,
                'status'        => 'lulus',
                'jenis_kelamin' => 'P',
                'tempat_lahir'  => 'Medan',
                'tanggal_lahir' => '2000-11-25',
                'alamat'        => 'Jl. Diponegoro No. 15, Medan',
            ],
            [
                'nim'           => '2023110001',
                'nama'          => 'Rizky Pratama',
                'email'         => 'rizky.pratama@mahasiswa.ac.id',
                'no_hp'         => '085678901234',
                'jurusan'       => 'Teknik Elektro',
                'prodi'         => 'Teknik Elektro',
                'angkatan'      => 2023,
                'semester'      => 3,
                'ipk'           => 3.20,
                'status'        => 'aktif',
                'jenis_kelamin' => 'L',
                'tempat_lahir'  => 'Yogyakarta',
                'tanggal_lahir' => '2003-07-12',
                'alamat'        => 'Jl. Malioboro No. 88, Yogyakarta',
            ],
        ];

        foreach ($data as $item) {
            Mahasiswa::create($item);
        }

        // Generate 45 mahasiswa acak
        Mahasiswa::factory(45)->create();
    }
}
