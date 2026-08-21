import 'package:flutter/material.dart';
import 'package:fronted_end/pages/order/order_bill.dart';
import 'package:fronted_end/providers/order_provider.dart';
import 'package:fronted_end/route/app_url.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class OrderedHistory extends StatefulWidget {
  const OrderedHistory({super.key});

  @override
  State<OrderedHistory> createState() => _OrderedHistoryState();
}

class _OrderedHistoryState extends State<OrderedHistory> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<OrderProvider>().fetchOrders();
    });
  }
  @override
  Widget build(BuildContext context) {
    final orderProvider = context.watch<OrderProvider>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 97, 205, 255),
        title: const Text('History', style: TextStyle(
          color: Color.fromARGB(255, 253, 253, 253)
        ),),
        leading: IconButton(
            onPressed: () {
              context.go(AppURL.home);
            },
            icon: const Icon(Icons.chevron_left)),
      ),
      body: orderProvider.isFetching 
          ?const Center(
            child: SizedBox(
              height: 30,
              child: CircularProgressIndicator(),
            ),
          ) :
          orderProvider.orderedHistory.isEmpty
          ? const Center(
              child: Text("You have never ordered any thing yet."),
            )
          : ListView.builder(
              itemCount: orderProvider.orderedHistory.length,
              itemBuilder: (context, index) {
                return OrderBill(order: orderProvider.orderedHistory[index]);
              },
            ),
    );
  }
}
