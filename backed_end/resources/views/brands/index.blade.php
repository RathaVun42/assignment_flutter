@extends('layouts.app')

@section('content')

<div class="d-flex justify-content-between mb-3">

    <h2>Brands & Categories</h2>

    <a href="{{ route('brands.create') }}" class="btn btn-primary">
        Add Brand
    </a>

</div>

@if(session('success'))
    <div class="alert alert-success">
        {{ session('success') }}
    </div>
@endif

@foreach($brands as $brand)

    <div class="card mb-3">

        <div class="card-header d-flex justify-content-between align-items-center">

            <div class="d-flex align-items-center gap-3">

                @if($brand->logo)
                    <img src="{{ asset('storage/'.$brand->logo) }}" width="40" style="object-fit:contain;">
                @endif

                <strong>{{ $brand->name }}</strong>

                <span class="badge bg-secondary">{{ $brand->categories->count() }} categories</span>

            </div>

            <div>

                <button class="btn btn-outline-secondary btn-sm" type="button"
                        data-bs-toggle="collapse" data-bs-target="#brand-{{ $brand->id }}">
                    View / Manage Categories
                </button>

                <a href="{{ route('brands.edit',$brand->id) }}" class="btn btn-warning btn-sm">
                    Edit
                </a>

                <form action="{{ route('brands.destroy',$brand->id) }}" method="POST" class="d-inline"
                      onsubmit="return confirm('Delete this brand? Its categories will be unassigned.')">
                    @csrf
                    @method('DELETE')
                    <button class="btn btn-danger btn-sm">Delete</button>
                </form>

            </div>

        </div>

        <div class="collapse" id="brand-{{ $brand->id }}">

            <div class="card-body">

                @if($brand->categories->count())

                    <table class="table table-sm table-bordered mb-4">
                        <thead>
                            <tr>
                                <th>Name</th>
                                <th>Description</th>
                                <th width="160">Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            @foreach($brand->categories as $category)
                                <tr>
                                    <td>{{ $category->name }}</td>
                                    <td>{{ $category->description }}</td>
                                    <td>
                                        <a href="{{ route('categories.edit',$category->id) }}"
                                           class="btn btn-warning btn-sm">Edit</a>

                                        <form action="{{ route('categories.destroy',$category->id) }}"
                                              method="POST" class="d-inline">
                                            @csrf
                                            @method('DELETE')
                                            <button class="btn btn-danger btn-sm">Delete</button>
                                        </form>
                                    </td>
                                </tr>
                            @endforeach
                        </tbody>
                    </table>

                @else

                    <p class="text-muted">No categories yet for this brand.</p>

                @endif

                <form action="{{ route('categories.store') }}" method="POST" class="row g-2 align-items-end">

                    @csrf

                    <input type="hidden" name="brand_id" value="{{ $brand->id }}">

                    <div class="col-md-4">
                        <label class="form-label">New Category Name</label>
                        <input type="text" name="name" class="form-control" required>
                    </div>

                    <div class="col-md-5">
                        <label class="form-label">Description</label>
                        <input type="text" name="description" class="form-control">
                    </div>

                    <div class="col-md-3">
                        <button class="btn btn-success w-100">Add Category</button>
                    </div>

                </form>

            </div>

        </div>

    </div>

@endforeach

@endsection