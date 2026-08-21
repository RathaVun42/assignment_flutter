@extends('layouts.app')

@section('content')

<div class="card">

<div class="card-header">

<h3>Add Category</h3>

</div>

<div class="card-body">

<form action="{{ route('categories.store') }}" method="POST">

@csrf

<div class="mb-3">

<label>Category Name</label>

<input type="text"
       name="name"
       class="form-control"
       required>

</div>

<div class="mb-3">

<label>Brand</label>

<select name="brand_id" class="form-control">
    <option value="">-- No Brand --</option>
    @foreach($brands as $brand)
        <option value="{{ $brand->id }}">{{ $brand->name }}</option>
    @endforeach
</select>

</div>

<div class="mb-3">

<label>Description</label>

<textarea name="description"
          class="form-control"></textarea>

</div>

<button class="btn btn-success">
Save
</button>

<a href="{{ route('categories.index') }}"
class="btn btn-secondary">

Back

</a>

</form>

</div>

</div>

@endsection