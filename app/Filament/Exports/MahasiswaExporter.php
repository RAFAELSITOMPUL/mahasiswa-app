<?php

namespace App\Filament\Exports;

use App\Models\Mahasiswa;
use Filament\Actions\Exports\ExportColumn;
use Filament\Actions\Exports\Exporter;
use Filament\Actions\Exports\Models\Export;

class MahasiswaExporter extends Exporter
{
    protected static ?string $model = Mahasiswa::class;

    public static function getColumns(): array
    {
        return [
            ExportColumn::make('nim')->label('NIM'),
            ExportColumn::make('nama')->label('Nama'),
            ExportColumn::make('email')->label('Email'),
            ExportColumn::make('no_hp')->label('No. HP'),
            ExportColumn::make('jurusan')->label('Jurusan'),
            ExportColumn::make('prodi')->label('Program Studi'),
            ExportColumn::make('angkatan')->label('Angkatan'),
            ExportColumn::make('semester')->label('Semester'),
            ExportColumn::make('ipk')->label('IPK'),
            ExportColumn::make('status')->label('Status'),
            ExportColumn::make('jenis_kelamin')->label('Jenis Kelamin')
                ->formatStateUsing(fn ($state) => $state === 'L' ? 'Laki-laki' : 'Perempuan'),
            ExportColumn::make('tempat_lahir')->label('Tempat Lahir'),
            ExportColumn::make('tanggal_lahir')->label('Tanggal Lahir'),
            ExportColumn::make('alamat')->label('Alamat'),
            ExportColumn::make('created_at')->label('Tanggal Daftar'),
        ];
    }

    public static function getCompletedNotificationBody(Export $export): string
    {
        $body = 'Export data mahasiswa selesai. ' . number_format($export->successful_rows) . ' baris berhasil diekspor.';

        if ($failedRowsCount = $export->getFailedRowsCount()) {
            $body .= ' ' . number_format($failedRowsCount) . ' baris gagal.';
        }

        return $body;
    }
}
