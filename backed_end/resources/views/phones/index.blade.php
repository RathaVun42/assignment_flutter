@extends('layouts.app')

@section('content')

<div class="d-flex justify-content-between mb-4">

<h2>Phone Management</h2>

<a href="{{ route('phones.create') }}" class="btn btn-primary">

<i class="bi bi-plus-circle"></i>

Add Phone

</a>

</div>

<div class="row">

@foreach($phones as $phone)

<div class="col-lg-4 mb-4">

<div class="card card-phone">

@if($phone->image)

<img src="{{ asset('storage/'.$phone->image) }}"
style="height:250px;object-fit:cover;">

@endif

<div class="card-body">

<h4>{{ $phone->name }}</h4>

<p class="text-muted">

{{ $phone->brand->name }}

</p>

<span class="badge bg-success">

${{ $phone->price }}

</span>

<span class="badge bg-primary">

{{ $phone->stock }} In Stock

</span>

<hr>

<p>

RAM :
<b>{{ $phone->ram }}</b>

</p>

<p>

Storage :
<b>{{ $phone->storage }}</b>

</p>

<p>

Color :
<b>{{ $phone->color }}</b>

</p>

<div class="d-grid gap-2">

<a href="{{ route('phones.edit',$phone->id) }}"
class="btn btn-warning">

Edit

</a>

<a href="{{ route('phones.stockHistory',$phone->id) }}"
class="btn btn-outline-primary">

<i class="bi bi-clock-history"></i>
Stock History

</a>

<form method="POST"
action="{{ route('phones.destroy',$phone->id) }}">

@csrf
@method('DELETE')

<button class="btn btn-danger w-100">

Delete

</button>

</form>

</div>

</div>

</div>

</div>

@endforeach

</div>

@endsection