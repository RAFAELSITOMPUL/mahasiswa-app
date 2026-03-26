<?php

namespace App\Filament\Widgets;

use App\Filament\Resources\MahasiswaResource;
use App\Models\Mahasiswa;
use Filament\Tables;
use Filament\Tables\Table;
use Filament\Widgets\TableWidget as BaseWidget;

class LatestMahasiswaWidget extends BaseWidget
{
    protected static ?string $heading = 'Mahasiswa Terbaru';

    protected static ?int $sort = 3;

    protected int | string | array $columnSpan = 'full';

    public function table(Table $table): Table
    {
        return $table
            ->query(
                Mahasiswa::query()->latest()->limit(10)
            )
            ->columns([
                Tables\Columns\TextColumn::make('nim')
                    ->label('NIM')
                    ->searchable(),

                Tables\Columns\TextColumn::make('nama')
                    ->label('Nama')
                    ->searchable(),

                Tables\Columns\TextColumn::make('jurusan')
                    ->label('Jurusan')
                    ->badge()
                    ->color('primary'),

                Tables\Columns\TextColumn::make('angkatan')
                    ->label('Angkatan'),

                Tables\Columns\TextColumn::make('status')
                    ->label('Status')
                    ->badge()
                    ->color(fn ($state) => match ($state) {
                        'aktif'   => 'success',
                        'cuti'    => 'warning',
                        'lulus'   => 'primary',
                        'dropout' => 'danger',
                        default   => 'gray',
                    })
                    ->formatStateUsing(fn ($state) => Mahasiswa::statusOptions()[$state] ?? $state),

                Tables\Columns\TextColumn::make('created_at')
                    ->label('Didaftarkan')
                    ->dateTime('d/m/Y'),
            ])
            ->actions([
                Tables\Actions\Action::make('view')
                    ->label('Lihat')
                    ->url(fn (Mahasiswa $record) => MahasiswaResource::getUrl('view', ['record' => $record]))
                    ->icon('heroicon-o-eye'),
            ]);
    }
}
