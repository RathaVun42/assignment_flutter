<?php

namespace App\Http\Controllers;

use App\Models\Phone;
use App\Models\Brand;

class HomeController extends Controller
{
    public function index()
    {
        $phones = Phone::with('brand', 'category')->latest()->get();
        $brands = Brand::all();

        return view('home.index', compact('phones', 'brands'));
    }

    public function show($id)
    {
        $phone = Phone::with('brand', 'category')->findOrFail($id);

        return view('home.phone_details', compact('phone'));
    }

    public function byBrand($id)
    {
        $brand = Brand::findOrFail($id);
        $phones = Phone::with('brand', 'category')->where('brand_id', $id)->latest()->get();
        $brands = Brand::all();

        return view('home.index', compact('phones', 'brands', 'brand'));
    }
}