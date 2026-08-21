@extends('layouts.app')

@section('content')

<h2 class="mb-4">Dashboard</h2>

<div class="row">

    <div class="col-md-3">
        <div class="card bg-primary text-white">
            <div class="card-body">
                <h5>Total Brands</h5>
                <h2>{{ $brands }}</h2>
            </div>
        </div>
    </div>

    <div class="col-md-3">
        <div class="card bg-success text-white">
            <div class="card-body">
                <h5>Total Categories</h5>
                <h2>{{ $categories }}</h2>
            </div>
        </div>
    </div>

    <div class="col-md-3">
        <div class="card bg-warning text-dark">
            <div class="card-body">
                <h5>Total Phones</h5>
                <h2>{{ $phones }}</h2>
            </div>
        </div>
    </div>

    <div class="col-md-3">
        <div class="card bg-danger text-white">
            <div class="card-body">
                <h5>Total Orders</h5>
                <h2>{{ $orders }}</h2>
            </div>
        </div>
    </div>

</div>

<hr class="my-4">

<div class="card shadow mb-4">
    <div class="card-header">Brands</div>
    <div class="card-body">
        <table class="table table-bordered">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Logo</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                @foreach($brandRows as $row)
                    <tr>
                        <td>{{ $row->id }}</td>
                        <td>{{ $row->name }}</td>
                        <td>
                            @if($row->logo)
                                <img src="{{ asset('storage/' . $row->logo) }}" width="60">
                            @endif
                        </td>
                        <td>
                            <a href="{{ route('brands.edit', $row->id) }}" class="btn btn-warning btn-sm">Edit</a>
                            <form action="{{ route('brands.destroy', $row->id) }}" method="POST" class="d-inline" onsubmit="return confirm('Delete this brand?')">
                                @csrf
                                @method('DELETE')
                                <button class="btn btn-danger btn-sm">Delete</button>
                            </form>
                        </td>
                    </tr>
                @endforeach
            </tbody>
        </table>
    </div>
</div>

<div class="card shadow mb-4">
    <div class="card-header">Categories</div>
    <div class="card-body">
        <table class="table table-bordered">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Description</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                @foreach($categoryRows as $row)
                    <tr>
                        <td>{{ $row->id }}</td>
                        <td>{{ $row->name }}</td>
                        <td>{{ $row->description }}</td>
                        <td>
                            <a href="{{ route('categories.edit', $row->id) }}" class="btn btn-warning btn-sm">Edit</a>
                            <form action="{{ route('categories.destroy', $row->id) }}" method="POST" class="d-inline" onsubmit="return confirm('Delete this category?')">
                                @csrf
                                @method('DELETE')
                                <button class="btn btn-danger btn-sm">Delete</button>
                            </form>
                        </td>
                    </tr>
                @endforeach
            </tbody>
        </table>
    </div>
</div>

<div class="card shadow mb-4">
    <div class="card-header">Phones</div>
    <div class="card-body">
        <table class="table table-bordered">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Image</th>
                    <th>Name</th>
                    <th>Brand</th>
                    <th>Category</th>
                    <th>Price</th>
                    <th>Stock</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                @foreach($phoneRows as $row)
                    <tr>
                        <td>{{ $row->id }}</td>
                        <td>
                            @if($row->image)
                                <img src="{{ asset('storage/' . $row->image) }}" width="60">
                            @endif
                        </td>
                        <td>{{ $row->name }}</td>
                        <td>{{ $row->brand->name ?? '-' }}</td>
                        <td>{{ $row->category->name ?? '-' }}</td>
                        <td>{{ $row->price }}</td>
                        <td>{{ $row->stock }}</td>
                        <td>
                            <a href="{{ route('phones.edit', $row->id) }}" class="btn btn-warning btn-sm">Edit</a>
                            <form action="{{ route('phones.destroy', $row->id) }}" method="POST" class="d-inline" onsubmit="return confirm('Delete this phone?')">
                                @csrf
                                @method('DELETE')
                                <button class="btn btn-danger btn-sm">Delete</button>
                            </form>
                        </td>
                    </tr>
                @endforeach
            </tbody>
        </table>
    </div>
</div>

<div class="card shadow mb-4">
    <div class="card-header">Orders</div>
    <div class="card-body">
        <table class="table table-bordered">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Customer</th>
                    <th>Items</th>
                    <th>Total</th>
                    <th>Status</th>
                    <th>Date</th>
                </tr>
            </thead>
            <tbody>
                @foreach($orderRows as $row)
                    <tr>
                        <td>{{ $row->id }}</td>
                        <td>{{ $row->user->name ?? 'Unknown' }}</td>
                        <td>
                            @foreach($row->items as $item)
                                {{ $item->phone->name ?? 'Deleted phone' }} &times; {{ $item->quantity }}<br>
                            @endforeach
                        </td>
                        <td>${{ number_format($row->total, 2) }}</td>
                        <td>
                            <form action="{{ route('orders.updateStatus', $row->id) }}" method="POST" class="d-flex gap-2">
                                @csrf
                                @method('PATCH')
                                <select name="status" class="form-select form-select-sm" onchange="this.form.submit()">
                                    <option value="pending" {{ $row->status === 'pending' ? 'selected' : '' }}>Pending</option>
                                    <option value="processing" {{ $row->status === 'processing' ? 'selected' : '' }}>Processing</option>
                                    <option value="completed" {{ $row->status === 'completed' ? 'selected' : '' }}>Completed</option>
                                    <option value="cancelled" {{ $row->status === 'cancelled' ? 'selected' : '' }}>Cancelled</option>
                                </select>
                            </form>
                        </td>
                        <td>{{ $row->created_at->format('M d, Y') }}</td>
                    </tr>
                @endforeach
            </tbody>
        </table>
    </div>
</div>

@endsection