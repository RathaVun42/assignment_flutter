@extends('layouts.app')

@section('content')

<div class="card">

<div class="card-header">

<h3>Edit Category</h3>

</div>

<div class="card-body">

<form action="{{ route('categories.update',$category->id) }}" method="POST">

@csrf
@method('PUT')

<div class="mb-3">

<label>Category Name</label>

<input type="text"
       name="name"
       value="{{ $category->name }}"
       class="form-control"
       required>

</div>

<div class="mb-3">

<label>Brand</label>

<select name="brand_id" class="form-control">
    <option value="">-- No Brand --</option>
    @foreach($brands as $brand)
        <option value="{{ $brand->id }}" {{ $category->brand_id == $brand->id ? 'selected' : '' }}>
            {{ $brand->name }}
        </option>
    @endforeach
</select>

</div>

<div class="mb-3">

<label>Description</label>

<textarea name="description"
          class="form-control">{{ $category->description }}</textarea>

</div>

<button class="btn btn-primary">
Update
</button>

<a href="{{ route('categories.index') }}"
class="btn btn-secondary">
Back
</a>

</form>

</div>

</div>

@endsection