<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Phone Store Admin</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body {
            background: #f4f6f9;
        }

        .sidebar {
            position: fixed;
            left: 0;
            top: 0;
            width: 250px;
            height: 100vh;
            background: #111827;
        }

        .sidebar h3 {
            color: white;
            padding: 20px;
            text-align: center;
        }

        .sidebar a {
            display: block;
            color: white;
            padding: 15px 20px;
            text-decoration: none;
            transition: .3s;
        }

        .sidebar a:hover {
            background: #2563eb;
        }

        .content {
            margin-left: 250px;
            padding: 30px;
        }

        .topbar {

            background: white;
            padding: 15px 25px;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, .08);
            margin-bottom: 30px;

        }

        .card-phone {

            border: none;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 8px 20px rgba(0, 0, 0, .08);

        }
    </style>

</head>

<body>

    <div class="sidebar">

        <a class="navbar-brand fw-bold flex-row" href="/">
            <h3 class="text-center">📱 Phone Store</h3>
        </a>

        <a href="/dashboard">
            <i class="bi bi-speedometer2"></i>
            Dashboard
        </a>

        <a href="/phones">
            <i class="bi bi-phone"></i>
            Phones
        </a>

        <a href="/brands">
            <i class="bi bi-apple"></i>
            Brands
        </a>

        <a href="{{ route('orders.index') }}" class="nav-link">
            <i class="bi bi-cart"></i>
            Orders
        </a>

    </div>

    <div class="content">

        <div class="topbar d-flex justify-content-between">

            <h3>Admin Dashboard</h3>

            <div>

                <button class="btn btn-primary">

                    <i class="bi bi-person-circle"></i>

                    Admin

                </button>

            </div>

        </div>

        @yield('content')
        

    </div>
    <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
    @yield('script')
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>