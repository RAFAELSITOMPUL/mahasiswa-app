<?php

namespace App\Filament\Resources;

use App\Filament\Resources\MahasiswaResource\Pages;
use App\Models\Mahasiswa;
use Filament\Forms;
use Filament\Forms\Form;
use Filament\Resources\Resource;
use Filament\Tables;
use Filament\Tables\Table;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\SoftDeletingScope;

class MahasiswaResource extends Resource
{
    protected static ?string $model = Mahasiswa::class;

    protected static ?string $navigationIcon = 'heroicon-o-academic-cap';

    protected static ?string $navigationLabel = 'Data Mahasiswa';

    protected static ?string $modelLabel = 'Mahasiswa';

    protected static ?string $pluralModelLabel = 'Data Mahasiswa';

    protected static ?int $navigationSort = 1;

    public static function form(Form $form): Form
    {
        return $form->schema([
            Forms\Components\Section::make('Informasi Akademik')
                ->schema([
                    Forms\Components\TextInput::make('nim')
                        ->label('NIM')
                        ->required()
                        ->unique(ignoreRecord: true)
                        ->maxLength(20)
                        ->placeholder('Contoh: 2021110001'),

                    Forms\Components\TextInput::make('nama')
                        ->label('Nama Lengkap')
                        ->required()
                        ->maxLength(100),

                    Forms\Components\Select::make('jurusan')
                        ->label('Jurusan')
                        ->options(Mahasiswa::jurusanOptions())
                        ->required()
                        ->searchable()
                        ->reactive()
                        ->afterStateUpdated(fn ($state, callable $set) => $set('prodi', $state)),

                    Forms\Components\TextInput::make('prodi')
                        ->label('Program Studi')
                        ->maxLength(100),

                    Forms\Components\TextInput::make('angkatan')
                        ->label('Angkatan')
                        ->required()
                        ->numeric()
                        ->minValue(2000)
                        ->maxValue(date('Y'))
                        ->placeholder('Contoh: 2021'),

                    Forms\Components\TextInput::make('semester')
                        ->label('Semester')
                        ->required()
                        ->numeric()
                        ->minValue(1)
                        ->maxValue(14)
                        ->default(1),

                    Forms\Components\TextInput::make('ipk')
                        ->label('IPK')
                        ->numeric()
                        ->minValue(0)
                        ->maxValue(4)
                        ->step(0.01)
                        ->default(0.00)
                        ->placeholder('Contoh: 3.75'),

                    Forms\Components\Select::make('status')
                        ->label('Status')
                        ->options(Mahasiswa::statusOptions())
                        ->required()
                        ->default('aktif'),
                ])
                ->columns(2),

            Forms\Components\Section::make('Informasi Pribadi')
                ->schema([
                    Forms\Components\TextInput::make('email')
                        ->label('Email')
                        ->email()
                        ->required()
                        ->unique(ignoreRecord: true)
                        ->maxLength(255),

                    Forms\Components\TextInput::make('no_hp')
                        ->label('No. HP')
                        ->tel()
                        ->maxLength(20)
                        ->placeholder('Contoh: 081234567890'),

                    Forms\Components\Select::make('jenis_kelamin')
                        ->label('Jenis Kelamin')
                        ->options([
                            'L' => 'Laki-laki',
                            'P' => 'Perempuan',
                        ])
                        ->required(),

                    Forms\Components\TextInput::make('tempat_lahir')
                        ->label('Tempat Lahir')
                        ->maxLength(100),

                    Forms\Components\DatePicker::make('tanggal_lahir')
                        ->label('Tanggal Lahir')
                        ->maxDate(now()->subYears(15)),

                    Forms\Components\Textarea::make('alamat')
                        ->label('Alamat')
                        ->rows(3)
                        ->columnSpanFull(),
                ])
                ->columns(2),

            Forms\Components\Section::make('Foto')
                ->schema([
                    Forms\Components\FileUpload::make('foto')
                        ->label('Foto Mahasiswa')
                        ->image()
                        ->directory('photos')
                        ->imageEditor()
                        ->maxSize(2048)
                        ->columnSpanFull(),
                ]),
        ]);
    }

    public static function table(Table $table): Table
    {
        return $table
            ->columns([
                Tables\Columns\ImageColumn::make('foto')
                    ->label('Foto')
                    ->disk('public')
                    ->getStateUsing(fn ($record) => $record->foto ? 'photos/' . $record->foto : null)
                    ->circular()
                    ->defaultImageUrl(fn ($record) => 'https://ui-avatars.com/api/?name=' . urlencode($record->nama) . '&color=7F9CF5&background=EBF4FF'),

                Tables\Columns\TextColumn::make('nim')
                    ->label('NIM')
                    ->searchable()
                    ->sortable()
                    ->copyable(),

                Tables\Columns\TextColumn::make('nama')
                    ->label('Nama')
                    ->searchable()
                    ->sortable(),

                Tables\Columns\TextColumn::make('jurusan')
                    ->label('Jurusan')
                    ->searchable()
                    ->sortable()
                    ->badge()
                    ->color('primary'),

                Tables\Columns\TextColumn::make('angkatan')
                    ->label('Angkatan')
                    ->sortable(),

                Tables\Columns\TextColumn::make('semester')
                    ->label('Smt')
                    ->sortable()
                    ->alignCenter(),

                Tables\Columns\TextColumn::make('ipk')
                    ->label('IPK')
                    ->sortable()
                    ->alignCenter()
                    ->color(fn ($state) => match (true) {
                        $state >= 3.5 => 'success',
                        $state >= 3.0 => 'warning',
                        default       => 'danger',
                    }),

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
                    ->label('Dibuat')
                    ->dateTime('d/m/Y')
                    ->sortable()
                    ->toggleable(isToggledHiddenByDefault: true),
            ])
            ->filters([
                Tables\Filters\SelectFilter::make('jurusan')
                    ->label('Jurusan')
                    ->options(Mahasiswa::jurusanOptions()),

                Tables\Filters\SelectFilter::make('status')
                    ->label('Status')
                    ->options(Mahasiswa::statusOptions()),

                Tables\Filters\SelectFilter::make('angkatan')
                    ->label('Angkatan')
                    ->options(fn () => Mahasiswa::distinct()->pluck('angkatan', 'angkatan')->sort()->toArray()),

                Tables\Filters\TrashedFilter::make(),
            ])
            ->actions([
                Tables\Actions\ViewAction::make(),
                Tables\Actions\EditAction::make(),
                Tables\Actions\DeleteAction::make(),
            ])
            ->bulkActions([
                Tables\Actions\BulkActionGroup::make([
                    Tables\Actions\DeleteBulkAction::make(),
                    Tables\Actions\ForceDeleteBulkAction::make(),
                    Tables\Actions\RestoreBulkAction::make(),
                ]),
            ])
            ->defaultSort('nama');
    }

    public static function getRelations(): array
    {
        return [];
    }

    public static function getPages(): array
    {
        return [
            'index'  => Pages\ListMahasiswas::route('/'),
            'create' => Pages\CreateMahasiswa::route('/create'),
            'view'   => Pages\ViewMahasiswa::route('/{record}'),
            'edit'   => Pages\EditMahasiswa::route('/{record}/edit'),
        ];
    }

    public static function getEloquentQuery(): Builder
    {
        return parent::getEloquentQuery()
            ->withoutGlobalScopes([
                SoftDeletingScope::class,
            ]);
    }

    public static function getNavigationBadge(): ?string
    {
        return static::getModel()::where('status', 'aktif')->count();
    }

    public static function getNavigationBadgeColor(): ?string
    {
        return 'success';
    }
}
