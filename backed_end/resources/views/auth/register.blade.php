@extends('layouts.home')

@section('content')

    <div class="container mt-5">
        <div class="row justify-content-center">

            <div class="col-md-5">

                <div class="card shadow">

                    <div class="card-header bg-success text-white">
                        <h3 class="text-center">Register</h3>
                    </div>

                    <div class="card-body">

                        <form action="{{ route('register.post') }}" method="POST" enctype="multipart/form-data">

                            @csrf
                            <div class="mb-3">
                                <label>Name</label>
                                <input type="text" name="name" class="form-control" required>
                            </div>

                            <div class="mb-3">
                                <label>Email</label>
                                <input type="email" name="email" class="form-control" required>
                            </div>

                            <div class="mb-3">
                                <label>Password</label>
                                <input type="password" name="password" class="form-control" required>
                            </div>
                            <div class="mb-3">

                                <label>Profile Image</label>    

                                <input type="file" name="image" class="form-control">

                            </div>

                            <div class="mb-3">
                                <label>Confirm Password</label>
                                <input type="password" name="password_confirmation" class="form-control" required>
                            </div>

                            <button type="submit" class="btn btn-success w-100">
                                Register
                            </button>

                        </form>

                    </div>

                </div>

            </div>

        </div>
    </div>

@endsection