<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\BrandController;
use App\Http\Controllers\CategoryController;
use App\Http\Controllers\PhoneController;
use App\Http\Controllers\HomeController;
use App\Http\Controllers\CartController;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\DashboardController;
use App\Http\Controllers\OrderController;
use App\Http\Controllers\StockController;

Route::resource('brands', BrandController::class);

Route::resource('categories', CategoryController::class);

Route::resource('phones', PhoneController::class);
Route::get('/brands/{brand}/categories', [CategoryController::class, 'getByBrand']);

Route::get('/', [HomeController::class, 'index'])->name('home');

Route::get('/phone/{id}', [HomeController::class, 'show'])->name('phone.details');

Route::get('/brands/{id}/phones', [HomeController::class, 'byBrand'])->name('home.byBrand');

Route::get('/login', [AuthController::class, 'login'])->name('login');
Route::post('/login', [AuthController::class, 'loginPost'])->name('login.post');
Route::get('/register', [AuthController::class, 'register'])->name('register');
Route::post('/register', [AuthController::class, 'registerPost'])->name('register.post');
Route::post('/logout', [AuthController::class, 'logout'])->name('logout');

Route::get('/dashboard', [DashboardController::class, 'index'])->middleware(['auth'])->name('dashboard');

Route::middleware('auth')->group(function () {
    Route::get('/cart', [CartController::class, 'index'])->name('cart');
    Route::post('/add_cart/{id}', [CartController::class, 'add'])->name('add.cart');
    Route::get('/remove_cart/{id}', [CartController::class, 'remove'])->name('remove.cart');
    Route::post('/checkout', [OrderController::class, 'checkout'])->name('checkout');
    Route::get('/orders', [OrderController::class, 'index'])->name('orders.index');
    Route::patch('/orders/{id}/status', [OrderController::class, 'updateStatus'])->name('orders.updateStatus');
});




Route::middleware('auth')->group(function () {
    Route::post('/phones/{id}/restock', [StockController::class, 'restock'])->name('phones.restock');
    Route::get('/phones/{id}/stock-history', [StockController::class, 'history'])->name('phones.stockHistory');
});