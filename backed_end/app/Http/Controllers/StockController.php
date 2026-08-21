<?php

namespace App\Http\Controllers;

use App\Models\Phone;
use App\Models\StockMovement;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class StockController extends Controller
{
    public function restock(Request $request, $id)
    {
        $request->validate([
            'quantity' => 'required|integer|min:1',
            'note' => 'nullable|string',
        ]);

        $phone = Phone::findOrFail($id);

        $phone->increment('stock', $request->quantity);

        StockMovement::create([
            'phone_id' => $phone->id,
            'type' => 'restock',
            'quantity' => $request->quantity,
            'note' => $request->note,
            'user_id' => Auth::id(),
        ]);

        return back()->with('success', 'Stock updated successfully.');
    }

    public function history($id)
    {
        $phone = Phone::findOrFail($id);
        $movements = $phone->stockMovements()->with('user')->get();

        return view('phones.stock_history', compact('phone', 'movements'));
    }
}