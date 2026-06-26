<?php

namespace Database\Factories;

use App\Models\Product;
use Illuminate\Database\Eloquent\Factories\Factory;

/**
 * @extends Factory<Product>
 */
class ProductFactory extends Factory
{
    /**
     * Define the model's default state.
     *
     * @return array<string, mixed>
     */
    public function definition(): array
    {
        return [
            'name' => $this->faker->word(),
            'desc' => 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Nobis doloremque, sunt odio numquam quidem corrupti explicabo dolore eaque molestias error exercitationem dolor ipsa enim, molestiae obcaecati neque eos. Qui, error.',

            // thumbnail'e rastgele bir dosya adı atıyoruz
            'thumbnail' => 'https://cdn.pixabay.com/photo/2021/08/03/06/47/clock-6518632_1280.jpg',
        ];
    }
}
