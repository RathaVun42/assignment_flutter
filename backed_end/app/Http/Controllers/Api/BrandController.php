<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Brand;

class BrandController extends Controller
{
    public function index()
    {
        return response()->json(Brand::with('categories')->get());
    }

    public function show($id)
    {
        return response()->json(Brand::with('categories')->findOrFail($id));
    }
}