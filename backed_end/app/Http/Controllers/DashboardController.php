<?php

namespace App\Http\Controllers;

use App\Models\Brand;
use App\Models\Category;
use App\Models\Phone;
use App\Models\Order;

class DashboardController extends Controller
{
    public function index()
    {
        $brandRows = Brand::all();
        $categoryRows = Category::all();
        $phoneRows = Phone::with('brand', 'category')->get();
        $orderRows = Order::with('user', 'items.phone')->latest()->get();

        $brands = $brandRows->count();
        $categories = $categoryRows->count();
        $phones = $phoneRows->count();
        $orders = $orderRows->count();

        return view('dashboard', compact(
            'brands', 'categories', 'phones', 'orders',
            'brandRows', 'categoryRows', 'phoneRows', 'orderRows'
        ));
    }
}