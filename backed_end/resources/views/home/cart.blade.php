@extends('layouts.home')

@section('content')

    <div class="container mt-5">

        <h2>Shopping Cart</h2>

        @if(session('success'))
            <div class="alert alert-success mt-3">{{ session('success') }}</div>
        @endif

        @if(session('error'))
            <div class="alert alert-danger mt-3">{{ session('error') }}</div>
        @endif

        @if($carts->count())

            <table class="table table-bordered mt-4">

                <thead>

                    <tr>

                        <th>Image</th>

                        <th>Name</th>

                        <th>Price</th>

                        <th>Quantity</th>

                        <th>Total</th>

                        <th>Action</th>

                    </tr>

                </thead>

                <tbody>

                    @php
                        $total = 0;
                    @endphp

                    @foreach($carts as $cart)

                        @php

                            $subtotal = $cart->phone->price * $cart->quantity;

                            $total += $subtotal;

                        @endphp

                        <tr>

                            <td>

                                <img src="{{ asset('storage/' . $cart->phone->image) }}" width="80">

                            </td>

                            <td>

                                {{ $cart->phone->name }}

                            </td>

                            <td>

                                ${{ number_format($cart->phone->price, 2) }}

                            </td>

                            <td>

                                {{ $cart->quantity }}

                            </td>

                            <td>

                                ${{ number_format($subtotal, 2) }}

                            </td>

                            <td>

                                <a href="{{ route('remove.cart', $cart->id) }}" class="btn btn-danger">

                                    Remove

                                </a>

                            </td>

                        </tr>

                    @endforeach

                </tbody>

            </table>

            <h3 class="text-end">

                Grand Total :

                ${{ number_format($total, 2) }}

            </h3>

            <div class="text-end">
                <form action="{{ route('checkout') }}" method="POST">
                    @csrf
                    <button type="submit" class="btn btn-primary btn-lg">
                        Checkout
                    </button>
                </form>
            </div>

        @else

            <div class="text-center py-5 mt-4">

                <i class="bi bi-cart-x" style="font-size: 60px; color: #ccc;"></i>

                <h4 class="mt-3 text-muted">Your cart is empty</h4>

                <p class="text-muted">Looks like you haven't added anything yet.</p>

                <a href="{{ route('home') }}" class="btn btn-primary mt-2">
                    Browse Phones
                </a>

            </div>

        @endif

    </div>

@endsection