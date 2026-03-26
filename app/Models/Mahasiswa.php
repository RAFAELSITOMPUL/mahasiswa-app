<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;

class Mahasiswa extends Model
{
    use HasFactory, SoftDeletes;

    protected $table = 'mahasiswas';

    protected $fillable = [
        'nim',
        'nama',
        'email',
        'no_hp',
        'jurusan',
        'prodi',
        'angkatan',
        'semester',
        'ipk',
        'status',
        'jenis_kelamin',
        'tempat_lahir',
        'tanggal_lahir',
        'alamat',
        'foto',
    ];

    protected function casts(): array
    {
        return [
            'tanggal_lahir' => 'date',
            'ipk' => 'float',
            'angkatan' => 'integer',
            'semester' => 'integer',
        ];
    }

    public function getFotoUrlAttribute(): ?string
    {
        if ($this->foto) {
            return asset('storage/photos/' . $this->foto);
        }
        return null;
    }

    public function getUmurAttribute(): ?int
    {
        return $this->tanggal_lahir?->age;
    }

    public function scopeAktif($query)
    {
        return $query->where('status', 'aktif');
    }

    public function scopeByJurusan($query, $jurusan)
    {
        return $query->where('jurusan', $jurusan);
    }

    public static function jurusanOptions(): array
    {
        return [
            'Teknik Informatika' => 'Teknik Informatika',
            'Sistem Informasi' => 'Sistem Informasi',
            'Teknik Elektro' => 'Teknik Elektro',
            'Teknik Mesin' => 'Teknik Mesin',
            'Manajemen' => 'Manajemen',
            'Akuntansi' => 'Akuntansi',
            'Hukum' => 'Hukum',
            'Kedokteran' => 'Kedokteran',
        ];
    }

    public static function statusOptions(): array
    {
        return [
            'aktif' => 'Aktif',
            'cuti' => 'Cuti',
            'lulus' => 'Lulus',
            'dropout' => 'Drop Out',
        ];
    }
}
