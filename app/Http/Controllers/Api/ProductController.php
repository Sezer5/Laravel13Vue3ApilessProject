<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Http\Resources\ProductResource;
use App\Models\Color;
use App\Models\Product;
use Illuminate\Http\Request;

class ProductController extends Controller
{
    public function index()
    {
        return ProductResource::collection(
            Product::with('colors')->get()
        )->additional([
            'colors' => Color::has('products')->latest()->get()
        ]);
    }

    public function productByColor(Color $color)
    {
        return ProductResource::collection(
            $color->products()->with('colors')->get()
        )->additional([
            'colors' => Color::has('products')->latest()->get(),
            'filter' => $color->name
        ]);
    }

    public function show(Product $product)
    {
        if (!$product) {
            abort(404);
        }

        return ProductResource::make(
            $product->load(['colors', 'sizes', 'reviews', 'category', 'brand'])
        );
    }

    public function filterProductByTerm($searchTerm)
    {
        return ProductResource::collection(
            Product::where('name', 'LIKE', '%' . $searchTerm . '%')->with(['colors'])->latest()->get()
        )->additional([
            'colors' => Color::has('products')->get(),
        ]);
    }
}
