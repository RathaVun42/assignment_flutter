@extends('layouts.home')

@section('content')

<div class="hero text-center">

    <h1>Welcome to Phone Store</h1>

    <p>Find your favorite smartphone with the best price.</p>

    <form class="row justify-content-center mt-4">

        <div class="col-md-6">

            <div class="input-group">

                <input
                    type="text"
                    class="form-control"
                    placeholder="Search phone...">

                <button class="btn btn-warning">
                    Search
                </button>

            </div>

        </div>

    </form>

</div>

<h2 class="mt-5 mb-3">Shop by Brand</h2>

<div class="d-flex flex-wrap gap-3 mb-5">

    <a href="{{ route('home') }}"
       class="btn {{ !isset($brand) ? 'btn-primary' : 'btn-outline-secondary' }}">
        All Brands
    </a>

    @foreach($brands as $b)

        <a href="{{ route('home.byBrand', $b->id) }}"
           class="btn {{ isset($brand) && $brand->id === $b->id ? 'btn-primary' : 'btn-outline-secondary' }} d-flex align-items-center gap-2">

            @if($b->logo)
                <img src="{{ asset('storage/' . $b->logo) }}" width="24" height="24" style="object-fit:contain;">
            @endif

            {{ $b->name }}

        </a>

    @endforeach

</div>

<h2 class="mb-4">
    {{ isset($brand) ? $brand->name . ' Phones' : 'Latest Phones' }}
</h2>

<div class="row">

@forelse($phones as $phone)

<div class="col-md-4 mb-4">

    <div class="card card-phone">

        @if($phone->image)
            <img src="{{ asset('storage/'.$phone->image) }}" class="card-img-top">
        @endif

        <div class="card-body">

            <h4>{{ $phone->name }}</h4>

            <p class="text-muted">
                {{ $phone->brand->name }}
            </p>

            <div class="price">
                ${{ number_format($phone->price,2) }}
            </div>

            <p class="mt-2">
                RAM: {{ $phone->ram }}<br>
                Storage: {{ $phone->storage }}
            </p>

            <a href="{{ route('phone.details',$phone->id) }}"
               class="btn btn-primary w-100">
                View Details
            </a>

        </div>

    </div>

</div>

@empty

    <p>No phones found for this brand yet.</p>

@endforelse

</div>

@endsection