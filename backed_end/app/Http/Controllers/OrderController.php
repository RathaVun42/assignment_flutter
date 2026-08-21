<?php

namespace App\Http\Controllers;

use App\Models\Cart;
use App\Models\Order;
use App\Models\OrderItem;
use App\Models\StockMovement;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;

class OrderController extends Controller
{
    public function checkout()
    {
        $carts = Cart::with('phone')->where('user_id', Auth::id())->get();

        if ($carts->isEmpty()) {
            return back()->with('error', 'Your cart is empty.');
        }

        DB::transaction(function () use ($carts) {

            $total = $carts->sum(function ($cart) {
                return $cart->phone->price * $cart->quantity;
            });

            $order = Order::create([
                'user_id' => Auth::id(),
                'total' => $total,
                'status' => 'pending',
            ]);

            foreach ($carts as $cart) {

                OrderItem::create([
                    'order_id' => $order->id,
                    'phone_id' => $cart->phone_id,
                    'quantity' => $cart->quantity,
                    'price' => $cart->phone->price,
                ]);

                $cart->phone->decrement('stock', $cart->quantity);

                StockMovement::create([
                    'phone_id' => $cart->phone_id,
                    'type' => 'sale',
                    'quantity' => -$cart->quantity,
                    'note' => 'Order #' . $order->id,
                    'user_id' => Auth::id(),
                ]);

                $cart->delete();
            }
        });

        return redirect()->route('orders.index')->with('success', 'Order placed successfully!');
    }

    public function index()
    {
        $orders = Order::with('items.phone')
        ->where('status', '!=', 'done')
            ->latest()
            ->get();

        return view('home.orders', compact('orders'));
    }

}   