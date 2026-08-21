@extends('layouts.home')

@section('content')

    <div class="container mt-5">

        <div class="row">

            <div class="col-md-6">

                @if($phone->image)

                    <img src="{{ asset('storage/' . $phone->image) }}" class="img-fluid rounded shadow">

                @endif

            </div>

            <div class="col-md-6">

                <h2>{{ $phone->name }}</h2>

                <h4 class="text-primary">
                    ${{ number_format($phone->price, 2) }}
                </h4>

                <hr>

                <p><strong>Brand:</strong> {{ $phone->brand->name }}</p>

                <p><strong>Category:</strong> {{ $phone->category->name }}</p>

                <p><strong>Model:</strong> {{ $phone->model }}</p>

                <p><strong>RAM:</strong> {{ $phone->ram }}</p>

                <p><strong>Storage:</strong> {{ $phone->storage }}</p>

                <p><strong>Color:</strong> {{ $phone->color }}</p>

                <p><strong>Battery:</strong> {{ $phone->battery_capacity }}</p>

                <p><strong>Stock:</strong> {{ $phone->stock }}</p>

                <p>{{ $phone->description }}</p>

                <form action="{{ route('add.cart', $phone->id) }}" method="POST"
                    class="d-inline-flex align-items-center gap-2">

                    @csrf

                    <input type="number" name="quantity" value="1" min="1" max="{{ $phone->stock }}" class="form-control"
                        style="width: 90px;">

                    <button type="submit" class="btn btn-success btn-lg">
                        Add To Cart
                    </button>

                </form>

                <a href="{{ route('home') }}" class="btn btn-secondary">

                    Back

                </a>

            </div>

        </div>

    </div>

@endsection