import 'package:flutter/material.dart';
import 'package:fronted_end/pages/order/order_bill.dart';
import 'package:fronted_end/providers/order_provider.dart';
import 'package:provider/provider.dart';

class OrderWidget extends StatefulWidget {
  const OrderWidget({super.key});

  @override
  State<OrderWidget> createState() => _OrderState();
}

class _OrderState extends State<OrderWidget> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.microtask(() {
      context.read<OrderProvider>().fetchOrders();
    });
  }

  @override
  Widget build(BuildContext context) {
    final orderProvider = context.watch<OrderProvider>();
    return !orderProvider.hasOrder
        ? const Center(
            child: Text("There is not order"),
          )
        : ListView.builder(
            itemCount: orderProvider.pendingOrder.length,
            itemBuilder: (context, index) {
              return OrderBill(order: orderProvider.pendingOrder[index]);
            },
          );
  }
}
