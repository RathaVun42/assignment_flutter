<?php

namespace App\Http\Controllers;

use App\Models\Cart;
use App\Models\Phone;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class CartController extends Controller
{
    // Display Cart
    public function index()
    {
        $carts = Cart::with('phone')
            ->where('user_id', Auth::id())
            ->get();

        return view('home.cart', compact('carts'));
    }

    // Add to Cart
    public function add(Request $request, $id)
    {
        if (!Auth::check()) {
            return redirect()->route('login');
        }

        $phone = Phone::findOrFail($id);

        $quantity = max(1, (int) $request->input('quantity', 1));

        $cart = Cart::firstOrCreate(
            [
                'user_id' => Auth::id(),
                'phone_id' => $phone->id,
            ],
            [
                'quantity' => 0,
            ]
        );

        $cart->increment('quantity', $quantity);

        return redirect()->route('cart')->with('success', 'Added to cart');
    }

    // Remove from Cart
    public function remove($id)
    {
        Cart::where('id', $id)
            ->where('user_id', Auth::id())
            ->delete();

        return redirect()->route('cart')
            ->with('success', 'Item removed.');
    }
}