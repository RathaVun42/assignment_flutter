<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Phone;
use Illuminate\Http\Request;

class PhoneController extends Controller
{
    public function index()
    {
        $phones = Phone::with('brand', 'category')->latest()->get()->where('disabled', false);
        foreach ($phones as $phone) {
            if ($phone->image) {
                $phone->image = url('storage/' . $phone->image);
            }
        }

        return response()->json($phones);
    }

    public function show($id)
    {
        return response()->json(
            Phone::with('brand', 'category')->findOrFail($id)
        );
    }

    public function byBrand($id)
    {
        return response()->json(
            Phone::with('brand', 'category')->where('brand_id', $id)->get()
        );
    }

    public function search(Request $request)
    {
        $products = Phone::with(['brand', 'category'])
            ->when($request->search, function ($query, $search) { //(query) The current Phone query builder. it's equals to Phone::query();
                                                                  //($search) is the value from $request->search. it's equals to $request->search;  
                $query->where(function ($q) use ($search) { // function in this line create a group of search condition;
                                                            // $q here is also a query builder for the group
                    $q->where('name', 'like', "%{$search}%")
                        ->orWhere('model', 'like', "%{$search}%")
                        ->orWhere('color', 'like', "%{$search}%")
                        ->orWhereHas('brand', function ($brandQuery) use ($search) {
                            $brandQuery->where('name', 'like', "%{$search}%");
                        })
                        ;
                });
            })

            ->when($request->brand_id, function ($query, $brandId) {
                $query->where('brand_id', $brandId);
            })

            ->when($request->category_id, function ($query, $categoryId) {
                $query->where('category_id', $categoryId);
            })

            ->when($request->min_price, function ($query, $minPrice) {
                $query->where('price', '>=', $minPrice);
            })

            ->when($request->max_price, function ($query, $maxPrice) {
                $query->where('price', '<=', $maxPrice);
            })

            ->get();
        foreach ($products as $phone) {
            if ($phone->image) {
                $phone->image = url('storage/' . $phone->image);
            }
        }
        return response()->json($products);

    }
}