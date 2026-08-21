@extends('layouts.app')

@section('content')

<div class="d-flex justify-content-between mb-3">
    <h2>Stock History — {{ $phone->name }}</h2>
    <a href="{{ route('phones.index') }}" class="btn btn-secondary">Back to Phones</a>
</div>

@if(session('success'))
    <div class="alert alert-success">{{ session('success') }}</div>
@endif

<div class="card mb-4">
    <div class="card-body">
        <p><strong>Current Stock:</strong> {{ $phone->stock }}</p>

        <form action="{{ route('phones.restock', $phone->id) }}" method="POST" class="row g-2 align-items-end">
            @csrf
            <div class="col-md-3">
                <label class="form-label">Add Quantity</label>
                <input type="number" name="quantity" min="1" class="form-control" required>
            </div>
            <div class="col-md-5">
                <label class="form-label">Note (optional)</label>
                <input type="text" name="note" class="form-control" placeholder="e.g. New shipment">
            </div>
            <div class="col-md-4">
                <button class="btn btn-success w-100">Restock</button>
            </div>
        </form>
    </div>
</div>

<table class="table table-bordered">
    <thead>
        <tr>
            <th>Date</th>
            <th>Type</th>
            <th>Quantity</th>
            <th>Note</th>
            <th>By</th>
        </tr>
    </thead>
    <tbody>
        @forelse($movements as $m)
            <tr>
                <td>{{ $m->created_at->format('M d, Y H:i') }}</td>
                <td>
                    <span class="badge bg-{{ $m->type === 'restock' ? 'success' : ($m->type === 'sale' ? 'danger' : 'secondary') }}">
                        {{ ucfirst($m->type) }}
                    </span>
                </td>
                <td>{{ $m->quantity > 0 ? '+' : '' }}{{ $m->quantity }}</td>
                <td>{{ $m->note }}</td>
                <td>{{ $m->user->name ?? 'System' }}</td>
            </tr>
        @empty
            <tr>
                <td colspan="5" class="text-center text-muted">No stock movements yet.</td>
            </tr>
        @endforelse
    </tbody>
</table>

@endsection