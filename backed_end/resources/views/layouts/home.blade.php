<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Phone Store</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body {
            background: #f5f7fb;
        }

        .navbar {
            background: #fff;
            box-shadow: 0 2px 10px rgba(0, 0, 0, .08);
        }

        .hero {
            background: linear-gradient(135deg, #2563eb, #1d4ed8);
            color: white;
            padding: 80px 0;
            border-radius: 20px;
            margin-top: 20px;
        }

        .card-phone {
            border: none;
            border-radius: 18px;
            overflow: hidden;
            transition: .3s;
            box-shadow: 0 5px 15px rgba(0, 0, 0, .08);
        }

        .card-phone:hover {
            transform: translateY(-8px);
        }

        .card-phone img {
            height: 240px;
            object-fit: cover;
        }

        .price {
            color: #0d6efd;
            font-weight: bold;
            font-size: 22px;
        }
    </style>
</head>

<body>

    <nav class="navbar navbar-expand-lg">
        <div class="container">

            <a class="navbar-brand fw-bold" href="{{ route('home') }}">
                📱 Phone Store
            </a>

            <div class="ms-auto d-flex align-items-center">

                <a href="{{ route('categories.index') }}" class="btn btn-outline-secondary me-2">
                    <i class="bi bi-grid"></i> Categories
                </a>

                <a href="{{ route('cart') }}" class="btn btn-outline-primary me-2">
                    <i class="bi bi-cart"></i> Cart
                </a>

                @guest

                    <a href="{{ route('login') }}" class="btn btn-primary">
                        Login
                    </a>

                @endguest

                @auth

                    <div class="dropdown">

                        <a class="btn btn-light dropdown-toggle" href="#" data-bs-toggle="dropdown">

                            @if(Auth::user()->image)
                                <img src="{{ asset('storage/' . Auth::user()->image) }}" width="40" height="40"
                                    class="rounded-circle me-2" style="object-fit: cover;">
                            @endif

                            {{ Auth::user()->name }}

                        </a>

                        <ul class="dropdown-menu dropdown-menu-end">

                            <li>
                                <a class="dropdown-item" href="#">
                                    My Profile
                                </a>
                            </li>

                            <li>
                                <a class="dropdown-item" href="{{ route('orders.index') }}">
                                    My Orders
                                </a>
                            </li>

                            <li><hr class="dropdown-divider"></li>

                            <li>
                                <form action="{{ route('logout') }}" method="POST">

                                    @csrf

                                    <button class="dropdown-item">
                                        Logout
                                    </button>

                                </form>
                            </li>

                        </ul>

                    </div>

                @endauth

            </div>

        </div>
    </nav>

    <div class="container">

        @yield('content')

    </div>

</body>

</html>