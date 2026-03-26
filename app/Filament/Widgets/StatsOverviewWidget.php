<?php

namespace App\Filament\Widgets;

use App\Models\Mahasiswa;
use App\Models\User;
use Filament\Widgets\StatsOverviewWidget as BaseWidget;
use Filament\Widgets\StatsOverviewWidget\Stat;

class StatsOverviewWidget extends BaseWidget
{
    protected static ?int $sort = 1;

    protected function getStats(): array
    {
        $totalMahasiswa   = Mahasiswa::count();
        $mahasiswaAktif   = Mahasiswa::where('status', 'aktif')->count();
        $mahasiswaLulus   = Mahasiswa::where('status', 'lulus')->count();
        $mahasiswaCuti    = Mahasiswa::where('status', 'cuti')->count();
        $rataRataIpk      = Mahasiswa::avg('ipk');
        $totalUser        = User::count();

        return [
            Stat::make('Total Mahasiswa', $totalMahasiswa)
                ->description('Semua data mahasiswa')
                ->descriptionIcon('heroicon-o-academic-cap')
                ->color('primary')
                ->chart([7, 3, 4, 5, 6, 3, 5, 3]),

            Stat::make('Mahasiswa Aktif', $mahasiswaAktif)
                ->description('Sedang menempuh studi')
                ->descriptionIcon('heroicon-o-check-circle')
                ->color('success')
                ->chart([3, 5, 4, 6, 8, 5, 7, 6]),

            Stat::make('Mahasiswa Lulus', $mahasiswaLulus)
                ->description('Telah menyelesaikan studi')
                ->descriptionIcon('heroicon-o-trophy')
                ->color('warning'),

            Stat::make('Mahasiswa Cuti', $mahasiswaCuti)
                ->description('Sedang cuti')
                ->descriptionIcon('heroicon-o-pause-circle')
                ->color('danger'),

            Stat::make('Rata-rata IPK', number_format($rataRataIpk ?? 0, 2))
                ->description('IPK keseluruhan mahasiswa')
                ->descriptionIcon('heroicon-o-chart-bar')
                ->color($rataRataIpk >= 3.0 ? 'success' : 'warning'),

            Stat::make('Total User', $totalUser)
                ->description('Pengguna sistem')
                ->descriptionIcon('heroicon-o-users')
                ->color('primary'),
        ];
    }
}
