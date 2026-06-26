<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Product extends Model
{
    use HasFactory;
    protected $fillable = ['name', 'desc', 'thumbnail'];

    public function colors()
    {
        return $this->belongsToMany(Color::class, 'color_product');
    }
}
