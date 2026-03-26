<?php

namespace Database\Factories;

use App\Models\Mahasiswa;
use Illuminate\Database\Eloquent\Factories\Factory;

class MahasiswaFactory extends Factory
{
    protected $model = Mahasiswa::class;

    public function definition(): array
    {
        $jurusan = fake()->randomElement(array_keys(Mahasiswa::jurusanOptions()));
        $angkatan = fake()->numberBetween(2018, 2024);
        $semester = fake()->numberBetween(1, 8);

        return [
            'nim' => $this->generateNIM($angkatan),
            'nama' => fake()->name(),
            'email' => fake()->unique()->safeEmail(),
            'no_hp' => '08' . fake()->numerify('#########'),
            'jurusan' => $jurusan,
            'prodi' => $jurusan,
            'angkatan' => $angkatan,
            'semester' => $semester,
            'ipk' => fake()->randomFloat(2, 2.00, 4.00),
            'status' => fake()->randomElement(['aktif', 'aktif', 'aktif', 'cuti', 'lulus']),
            'jenis_kelamin' => fake()->randomElement(['L', 'P']),
            'tempat_lahir' => fake()->city(),
            'tanggal_lahir' => fake()->dateTimeBetween('-28 years', '-18 years')->format('Y-m-d'),
            'alamat' => fake()->address(),
            'foto' => null,
        ];
    }

    private function generateNIM(int $angkatan): string
    {
        return $angkatan . fake()->unique()->numerify('######');
    }
}
