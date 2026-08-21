<?php

namespace App\Http\Controllers;

use App\Models\Phone;
use App\Models\Brand;
use App\Models\Category;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;

class PhoneController extends Controller
{
    public function index()
    {
        $phones = Phone::with('brand', 'category')->get();

        return view('phones.index', compact('phones'));
    }

    public function create()
    {
        $brands = Brand::all();
        $categories = Category::all();

        return view('phones.create', compact('brands', 'categories'));
    }

    public function store(Request $request)
    {
        $request->validate([
            'brand_id' => 'required',
            'category_id' => 'required',
            'name' => 'required',
            'price' => 'required|numeric',
            'stock' => 'required|integer',
            'image' => 'nullable|image',
        ]);

        $phone = new Phone();

        $phone->brand_id = $request->brand_id;
        $phone->category_id = $request->category_id;
        $phone->name = $request->name;
        $phone->model = $request->model;
        $phone->price = $request->price;
        $phone->stock = $request->stock;
        $phone->ram = $request->ram;
        $phone->storage = $request->storage;
        $phone->color = $request->color;
        $phone->battery_capacity = $request->battery_capacity;
        $phone->description = $request->description;

        if ($request->hasFile('image')) {
            $path = $request->file('image')->store('phones', 'public');
            $phone->image = $path;
        }

        $phone->save();

        return redirect()->route('phones.index')
            ->with('success', 'Phone Added Successfully');
    }

    public function edit($id)
    {
        $phone = Phone::findOrFail($id);
        $brands = Brand::all();
        $categories = Category::all();

        return view('phones.edit', compact('phone', 'brands', 'categories'));
    }

    public function update(Request $request, $id)
    {
        $phone = Phone::findOrFail($id);

        $phone->brand_id = $request->brand_id;
        $phone->category_id = $request->category_id;
        $phone->name = $request->name;
        $phone->model = $request->model;
        $phone->price = $request->price;
        $phone->stock = $request->stock;
        $phone->ram = $request->ram;
        $phone->storage = $request->storage;
        $phone->color = $request->color;
        $phone->battery_capacity = $request->battery_capacity;
        $phone->description = $request->description;

        if ($request->hasFile('image')) {

            if ($phone->image) {
                Storage::disk('public')->delete($phone->image);
            }

            $path = $request->file('image')->store('phones', 'public');
            $phone->image = $path;
        }

        $phone->save();

        return redirect()->route('phones.index')
            ->with('success', 'Phone Updated Successfully');
    }

    public function destroy($id)
{
    $phone = Phone::findOrFail($id);

    if ($phone->image) {
        Storage::disk('public')->delete($phone->image);
    }

    $phone->delete();

    return redirect()->route('phones.index')
        ->with('success', 'Phone Deleted Successfully');
}

}