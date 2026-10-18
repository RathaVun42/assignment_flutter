import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fronted_end/pages/cart/cart_item.dart';
import 'package:fronted_end/pages/payment/paymentScreen.dart';
import 'package:fronted_end/providers/cart_provider.dart';
import 'package:fronted_end/route/app_url.dart';
import 'package:fronted_end/services/cart_services.dart';
import 'package:fronted_end/services/payment_service.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  Future<void> checkout() async {
    final carts = context.read<CartProvider>();
    final data = {
      "items": carts.items
          .map((item) => {
                "phone_id": item.product.id,
                "quantity": item.quantity,
              })
          .toList()
    };

    try {
      final response = await CartServices.createOrder(data);
      if (response.statusCode == 200) {
        // Order created successfully
        final id = jsonDecode(response.body)['orderId'];
        // print('Order id  $id');
        final paymentService = PaymentService();

        final payment = await paymentService.createPayment(id);
        if (!mounted) {
          return;
        }
        await Navigator.push( //"Put a new screen on top of the current screen."
          context,
          MaterialPageRoute(
            builder: (context) => PaymentScreen(
              payment: payment,
              paymentService: paymentService,
            ),
          ),
        );
        carts.clear();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Order created successfully!')),
        );
      } else {
        // Handle error
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to create order.')),
        );
      }
    } catch (e) {
      print(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    final carts = context.watch<CartProvider>();
    return carts.itemCount == 0
        ? Center(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Empty, Let's have some shopping!"),
                IconButton(
                    onPressed: () {
                      context.go(AppURL.home);
                    },
                    icon: const Icon(Icons.shopify))
              ],
            ),
          )
        : Stack(
            children: [
              Column(
                children: [
                  ...carts.items.map((item) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: CartItemWidget(
                        productName: item.product.name,
                        price: item.product.price,
                        qty: item.quantity,
                        cartItem: item,
                      ),
                    );
                  })
                ],
              ),
              Positioned(
                left: 16,
                right: 16,
                bottom: 10, // Above BottomNavigationBar
                child: Card(
                  child: ListTile(
                    title:
                        Text("${context.read<CartProvider>().totalPrice} \$"),
                    trailing: Badge(
                      isLabelVisible: carts.hasNew,
                      child: ElevatedButton(
                        onPressed: () {
                          carts.setHasNewCart(false);
                          checkout();
                        },
                        child: const Text("Checkout"),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
  }
}
