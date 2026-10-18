<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Cart;
use App\Models\Order;
use App\Services\OrderService;
use Illuminate\Http\Request;

class OrderController extends Controller
{
    // public function checkout(Request $request)
    // {
    //     $userId = $request->user()->id;

    //     $carts = Cart::with('phone')->where('user_id', $userId)->get();

    //     if ($carts->isEmpty()) {
    //         return response()->json(['message' => 'Your cart is empty.'], 422);
    //     }

    //     $order = DB::transaction(function () use ($carts, $userId) {

    //         $total = $carts->sum(fn($cart) => $cart->phone->price * $cart->quantity);

    //         $order = Order::create([
    //             'user_id' => $userId,
    //             'total' => $total,
    //             'status' => 'pending',
    //         ]);

    //         foreach ($carts as $cart) {

    //             OrderItem::create([
    //                 'order_id' => $order->id,
    //                 'phone_id' => $cart->phone_id,
    //                 'quantity' => $cart->quantity,
    //                 'price' => $cart->phone->price,
    //             ]);

    //             $cart->phone->decrement('stock', $cart->quantity);

    //             StockMovement::create([
    //                 'phone_id' => $cart->phone_id,
    //                 'type' => 'sale',
    //                 'quantity' => -$cart->quantity,
    //                 'note' => 'Order #' . $order->id,
    //                 'user_id' => $userId,
    //             ]);

    //             $cart->delete();
    //         }

    //         return $order;
    //     });

    //     return response()->json($order->load('items.phone'), 201);
    // }

    public function checkout(Request $request, OrderService $orderService){
        $request->validate([
            'items' => 'required|array',
            'items.*.phone_id' => 'required|exists:phones,id',
            'items.*.quantity' => 'required|integer|min:1',
        ]);


    $order = $orderService->createOrder(
        $request->user()->id,
        $request->items
    );


    return response()->json([
        'orderId' => $order->id,
        'order' => $order,
    ]);
    }
    public function index(Request $request)
    {
        $orders = Order::with(['items.phone', 
                            'items.phone.brand',
                            'items.phone.category'
                            ]) // equals to Order::with([
                                                                //     'items',
                                                                //     'items.phone'
                                                                // ])->get();
            ->where('user_id', $request->user()->id)
            ->latest()
            ->get();

            

        return response()->json($orders);
    }

    public function show(Request $request, $id)
    {
        $order = Order::with('items.phone')
            ->where('user_id', $request->user()->id)
            ->findOrFail($id);

        return response()->json($order);
    }

    public function store(Request $request){
        $request->validate(
            [
                'total' => 'required|numeric|min:0',
            ]
        );
        $user_id = $request->user()->id;
        $total = $request->total;
        $order = Order::create([
            'user_id' => $user_id,
            'total' => $total,
            'status' => 'pending',
        ]);

        return response()->json($order, 201);
    }
    public function delete($id){
        $order = Order::where('id', $id);
        $order->delete();
        return response()->json(['message' => 'You have canceled the order.']);
    }
}