<?php

namespace App\Filament\Widgets;

use App\Models\Mahasiswa;
use Filament\Widgets\ChartWidget;

class MahasiswaChartWidget extends ChartWidget
{
    protected static ?string $heading = 'Mahasiswa per Jurusan';

    protected static ?int $sort = 2;

    protected int | string | array $columnSpan = 'full';

    protected function getData(): array
    {
        $data = Mahasiswa::selectRaw('jurusan, COUNT(*) as total')
            ->groupBy('jurusan')
            ->orderByDesc('total')
            ->get();

        return [
            'datasets' => [
                [
                    'label'           => 'Jumlah Mahasiswa',
                    'data'            => $data->pluck('total')->toArray(),
                    'backgroundColor' => [
                        '#3B82F6', '#10B981', '#F59E0B', '#EF4444',
                        '#8B5CF6', '#06B6D4', '#EC4899', '#14B8A6',
                    ],
                ],
            ],
            'labels' => $data->pluck('jurusan')->toArray(),
        ];
    }

    protected function getType(): string
    {
        return 'bar';
    }
}
