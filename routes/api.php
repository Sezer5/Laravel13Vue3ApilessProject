<?php

use App\Http\Controllers\Api\ProductController;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;


Route::get('products', [ProductController::class, "index"]);
Route::get('products/{color}/productByColor', [ProductController::class, "productByColor"]);
Route::get('products/{product}/show', [ProductController::class, "show"]);
Route::get('products/{searchTerm}/filterProductByTerm', [ProductController::class, "filterProductByTerm"]);
