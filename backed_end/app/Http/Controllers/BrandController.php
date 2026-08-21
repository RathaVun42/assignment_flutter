<?php

namespace App\Http\Controllers;

use App\Models\Brand;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;

class BrandController extends Controller
{
public function index()
{
    $brands = Brand::with('categories')->get();

    return view('brands.index', compact('brands'));
}

    public function create()
    {
        return view('brands.create');
    }

    public function store(Request $request)
    {
        $request->validate([
            'name' => 'required',
            'logo' => 'nullable|image'
        ]);

        $brand = new Brand();

        $brand->name = $request->name;

        if($request->hasFile('logo')){

            $path = $request->file('logo')->store('brands','public');

            $brand->logo = $path;

        }

        $brand->save();

        return redirect()->route('brands.index')
                ->with('success','Brand Added Successfully');
    }

    public function edit($id)
    {
        $brand = Brand::findOrFail($id);

        return view('brands.edit', compact('brand'));
    }

    public function update(Request $request,$id)
    {
        $brand = Brand::findOrFail($id);

        $brand->name = $request->name;

        if($request->hasFile('logo')){

            if($brand->logo){

                Storage::disk('public')->delete($brand->logo);

            }

            $path = $request->file('logo')->store('brands','public');

            $brand->logo = $path;

        }

        $brand->save();

        return redirect()->route('brands.index')
                ->with('success','Brand Updated Successfully');
    }

    public function destroy($id)
    {
        $brand = Brand::findOrFail($id);

        if($brand->logo){

            Storage::disk('public')->delete($brand->logo);

        }

        $brand->delete();

        return redirect()->route('brands.index')
                ->with('success','Brand Deleted Successfully');
    }

}