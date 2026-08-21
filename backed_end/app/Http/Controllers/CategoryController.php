<?php

namespace App\Http\Controllers;

use App\Models\Category;
use App\Models\Brand;
use Illuminate\Http\Request;

class CategoryController extends Controller
{
    public function index()
    {
        $categories = Category::with('brand')->get();
        return view('categories.index', compact('categories'));
    }

    public function create()
    {
        $brands = Brand::all();
        return view('categories.create', compact('brands'));
    }

    public function store(Request $request)
    {
        $request->validate([
            'name' => 'required',
            'description' => 'nullable',
            'brand_id' => 'nullable|exists:brands,id',
        ]);

        Category::create([
            'name' => $request->name,
            'description' => $request->description,
            'brand_id' => $request->brand_id,
        ]);

        return redirect()->route('categories.index')
            ->with('success', 'Category added successfully.');
    }

    public function edit($id)
    {
        $category = Category::findOrFail($id);
        $brands = Brand::all();
        return view('categories.edit', compact('category', 'brands'));
    }

    public function update(Request $request, $id)
    {
        $category = Category::findOrFail($id);

        $request->validate([
            'name' => 'required',
            'description' => 'nullable',
            'brand_id' => 'nullable|exists:brands,id',
        ]);

        $category->update([
            'name' => $request->name,
            'description' => $request->description,
            'brand_id' => $request->brand_id,
        ]);

        return redirect()->route('categories.index')
            ->with('success', 'Category updated successfully.');
    }

    public function destroy($id)
    {
        Category::findOrFail($id)->delete();

        return redirect()->route('brands.index')
            ->with('success', 'Category deleted successfully.');
    }

    public function getByBrand($brandId)
    {
        $categories = Category::where('brand_id', $brandId)
            ->select('id', 'name')
            ->get();

        return response()->json($categories);
    }
}