import 'package:flutter/material.dart';
import 'package:fronted_end/providers/bottom_app_bar.dart';
import 'package:fronted_end/providers/cart_provider.dart';
import 'package:fronted_end/route/app_url.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class MainBottomAppBar extends StatefulWidget {
  final BuildContext parentContext;
  const MainBottomAppBar({super.key, required this.parentContext});

  @override
  State<MainBottomAppBar> createState() => _MainBottomAppBarState();
}

class _MainBottomAppBarState extends State<MainBottomAppBar> {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<BottomAppBarState>();
    final cartProvider = context.watch<CartProvider>();
    return BottomNavigationBar(
      backgroundColor: const Color.fromARGB(255, 97, 205, 255),
      selectedItemColor: const Color.fromARGB(255, 255, 255, 255),
      unselectedItemColor: const Color.fromARGB(255, 0, 67, 121),
      showSelectedLabels: true,
      showUnselectedLabels: true,
      type: BottomNavigationBarType.fixed,
      currentIndex: provider.tapIndex,
      onTap: (index) {
        setState(() {
          provider.setTapIndex(index);
        });
        switch (index) {
          case 0:
            widget.parentContext.go(AppURL.home);
            break;
          case 1:
            widget.parentContext.go(AppURL.cart);
  
            break;
          case 2:
            widget.parentContext.go(AppURL.search);
            break;
          case 3:
            context.go(AppURL.order);
            break;
        }
      },
      items: [
        const BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
        BottomNavigationBarItem(
            icon: Badge(
                isLabelVisible: cartProvider.hasNew,
                child: const Icon(Icons.card_travel_rounded)),
            label: "Cart"),
        const BottomNavigationBarItem(
            icon: Icon(Icons.search), label: "Search Product"),
        const BottomNavigationBarItem(
            icon: Icon(Icons.production_quantity_limits), label: "Order")
      ],
    );
  }
}
