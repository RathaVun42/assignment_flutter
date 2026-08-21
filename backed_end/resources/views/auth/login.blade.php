@extends('layouts.home')

@section('content')

    <div class="container mt-5">

        <div class="row justify-content-center">

            <div class="col-md-5">

                <div class="card shadow">

                    <div class="card-header bg-primary text-white text-center">
                        <h3>Customer Login</h3>
                    </div>

                    <div class="card-body">

                        @if(session('error'))
                            <div class="alert alert-danger">
                                {{ session('error') }}
                            </div>
                        @endif

                        <form action="{{ route('login.post') }}" method="POST">

                            @csrf

                            <div class="mb-3">
                                <label>Email</label>

                                <input type="email" name="email" class="form-control" required>

                            </div>

                            <div class="mb-3">
                                <label>Password</label>

                                <input type="password" name="password" class="form-control" required>

                            </div>

                            <button type="submit" class="btn btn-primary w-100">

                                Login

                            </button>

                        </form>

                        <hr>

                        <p class="text-center">
                            Don't have an account?
                            <a href="{{ route('register') }}">
                                Register
                            </a>
                        </p>

                    </div>

                </div>

            </div>

        </div>

    </div>

@endsection