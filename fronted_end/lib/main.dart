import 'package:flutter/material.dart';
import 'package:fronted_end/providers/bottom_app_bar.dart';
import 'package:fronted_end/providers/cart_provider.dart';
import 'package:fronted_end/providers/order_provider.dart';
import 'package:fronted_end/providers/product_provider.dart';
import 'package:fronted_end/route/app_route.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(providers: [
      ChangeNotifierProvider(create: (_) => CartProvider()),
      ChangeNotifierProvider(create: (_) => ProductProvider()),
      ChangeNotifierProvider(create: (_) => BottomAppBarState()),
      ChangeNotifierProvider(create: (_) => OrderProvider())
    ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: MyRoute().router,
    );
  }
}
