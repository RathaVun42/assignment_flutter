import 'package:flutter/material.dart';
import 'package:fronted_end/pages/auth/login.dart';
import 'package:fronted_end/pages/auth/logout.dart';
import 'package:fronted_end/pages/auth/register.dart';
import 'package:fronted_end/pages/layout/main_layout.dart';
import 'package:fronted_end/pages/cart/cart.dart';
import 'package:fronted_end/pages/order/order.dart';
import 'package:fronted_end/pages/order/ordered_history.dart';
import 'package:fronted_end/pages/product/home.dart';
import 'package:fronted_end/pages/product/search.dart';
import 'package:fronted_end/route/app_url.dart';
import 'package:fronted_end/services/auth.dart';
import 'package:go_router/go_router.dart';


class MyRoute {
  GoRouter router = GoRouter(
    redirect: (context, state) async {
      final loggedIn = await AuthService.getToken();
      final loggingIn = state.matchedLocation == '/';
      final registering = state.matchedLocation == '/register';
      if (loggedIn == null && !loggingIn && !registering) {
        return '/';
      }

      if (loggedIn != null && loggingIn) {
        return '/dashboard';
      }

      if (loggedIn != null && registering) {
        return '/dashboard';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const Login(),
      ),
      GoRoute(
          path: '/register',
          builder: (context, state) {
            return const Register();
          }),
      ShellRoute(
          builder: (context, state, child) {
            return MainLayout(child: child);
          },
          routes: [
            GoRoute(
              path: AppURL.home,
              builder: (context, state) {
                return const ProductHome();
              },
            ),
            GoRoute(
              path: AppURL.cart,
              builder: (context, state) {
                return const Cart();
              },
            ),
            GoRoute(
              path: AppURL.search,
              builder: (context, state) {
                return const SearchProduct();
              },
            ),
            GoRoute(
              path: AppURL.order,
              builder: (context, state) {
                return const OrderWidget();
              },
            ),
            GoRoute(
              path: AppURL.logout,
              builder: (context, state) => const Logout(),
              ),
           
          ]),
      GoRoute(
        path: AppURL.history,
        builder: (context, state) {
          return OrderedHistory();
        },),
    ],
    errorBuilder: (context, state) {
      return Center(
        child: Text(state.error.toString()),
      );
    },
  );
}
