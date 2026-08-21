<?php
namespace App\Services;

use App\Models\Order;
use App\Models\Phone;
use Illuminate\Support\Facades\DB;


class OrderService
{

    public function createOrder($userId, $items, $currency = 'KHR')
    {
        return DB::transaction(function () use ($currency, $userId, $items) { // using transaction to ensure that if any part of the order creation fails, the entire operation will be rolled back, maintaining data integrity.
            $total = 0;
            foreach($items as $item){

                $phone = Phone::findOrFail(
                    $item['phone_id']
                );


                $total += $phone->price * $item['quantity'];

            }


            // create order

            $order = Order::create([
                'user_id' => $userId,
                'total' => $total,
                'status' => 'pending',
                'currency' => $currency
            ]);

            // create order items

            foreach($items as $item){

                $phone = Phone::findOrFail(
                    $item['phone_id']
                );

                $order->items()->create([

                    'phone_id' => $phone->id,

                    'quantity' => $item['quantity'],

                    'price' => $phone->price

                ]);

            }
            return $order->load('items'); // this works similar to with('items.phone') but without loading the phone relationship. It will load the items relationship of the order, which contains the order items associated with that order.
                                          // it will return the order object with its associated order items, but the order items will not have their associated phone data loaded. If you want to access the phone data for each order item, you would need to load the phone relationship separately or use with('items.phone') when querying the order.
                                          // items here is a function in Order model that defines the relationship between Order and OrderItem. It specifies that an order can have many order items, and it allows you to access the order items associated with a specific order instance.  
        });

    }

}