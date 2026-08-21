@extends('layouts.home')

@section('content')

    <div class="container mt-5">

        <h2>My Orders</h2>

        @if(session('success'))
            <div class="alert alert-success mt-3">{{ session('success') }}</div>
        @endif

        @forelse($orders as $order)

            <div class="card mt-4">

                <div class="card-header d-flex justify-content-between">
                    <span>Order #{{ $order->id }} &mdash; {{ $order->created_at->format('M d, Y') }}</span>
                    <span class="badge bg-secondary">{{ ucfirst($order->status) }}</span>
                </div>

                <div class="card-body">

                    <table class="table table-sm">
                        <thead>
                            <tr>
                                <th>Phone</th>
                                <th>Qty</th>
                                <th>Price</th>
                                <th>Subtotal</th>
                            </tr>
                        </thead>
                        <tbody>
                            @foreach($order->items as $item)
                                <tr>
                                    <td>{{ $item->phone->name ?? 'Deleted phone' }}</td>
                                    <td>{{ $item->quantity }}</td>
                                    <td>${{ number_format($item->price, 2) }}</td>
                                    <td>${{ number_format($item->price * $item->quantity, 2) }}</td>
                                </tr>
                            @endforeach
                        </tbody>
                    </table>

                    <h5 class="text-end">Total: ${{ number_format($order->total, 2) }}</h5>

                </div>

            </div>

        @empty

            <p class="mt-4">You have no orders yet.</p>

        @endforelse

    </div>

@endsection