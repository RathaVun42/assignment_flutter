<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Cart;
use App\Models\Phone;
use Illuminate\Http\Request;

class CartController extends Controller
{
    public function index(Request $request)
    {
        $carts = Cart::with('phone')->where('user_id', $request->user()->id)->get();

        return response()->json($carts);
    }

    public function add(Request $request, $id)
    {
        $request->validate([
            'quantity' => 'nullable|integer|min:1',
        ]);

        $phone = Phone::findOrFail($id);

        $quantity = max(1, (int) $request->input('quantity', 1));

        $cart = Cart::where('phone_id', $id)
            ->where('user_id', $request->user()->id)
            ->first();

        if ($cart) {
            $cart->quantity += $quantity;
            $cart->save();
        } else {
            $cart = Cart::create([
                'user_id' => $request->user()->id,
                'phone_id' => $id,
                'quantity' => $quantity,
            ]);
        }

        return response()->json($cart->load('phone'));
    }

    public function remove(Request $request, $id)
    {
        Cart::where('id', $id)
            ->where('user_id', $request->user()->id)
            ->firstOrFail()
            ->delete();

        return response()->json(['message' => 'Removed from cart']);
    }
}