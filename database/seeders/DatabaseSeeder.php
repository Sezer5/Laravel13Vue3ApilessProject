<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    use WithoutModelEvents;

    /**
     * Seed the application's database.
     */
    public function run(): void
    {
        \App\Models\User::factory(1)->create();

        // Önce renkleri oluştur
        $this->call([ColorSeeder::class]);

        // Renk ID'lerini al
        $colorIds = \App\Models\Color::all()->pluck('id');

        // 20 tane ürün üret ve her birine rastgele renk ata
        \App\Models\Product::factory(20)->create()->each(function ($product) use ($colorIds) {
            // Her ürün için rastgele 1 ile 3 arası renk ata
            $product->colors()->attach(
                $colorIds->random(rand(1, 3))
            );
        });
    }
}
