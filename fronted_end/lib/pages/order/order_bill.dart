import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fronted_end/models/order.dart';
import 'package:fronted_end/models/order_item.dart';
import 'package:fronted_end/pages/api_url.dart';
import 'package:fronted_end/providers/order_provider.dart';
import 'package:fronted_end/services/order_services.dart';
import 'package:provider/provider.dart';

class OrderBill extends StatelessWidget {
  final Order order;

  const OrderBill({
    super.key,
    required this.order,
  });

  @override
  Widget build(BuildContext context) {
    final orderProvider = context.watch<OrderProvider>();
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // =========================
            // ORDER HEADER
            // =========================
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Order #${order.id}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.orange.shade100,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        order.status.toUpperCase(),
                        style: TextStyle(
                          color: Colors.orange.shade800,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    if (order.status.toUpperCase() == 'PENDING') ...[
                      Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 2,
                          ),
                          height: 36,
                          width: 76,
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 255, 0, 0),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: TextButton(
                              onPressed: () async {
                                final res =
                                    await OrderServices.cancelOrder(order.id);
                                if (res.statusCode == 200) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                        content: Text(
                                            jsonDecode(res.body)['message'])),
                                  );
                                  orderProvider.refreshOrder(order.id);
                                }
                              },
                              child: const Text("Cancel"))),
                    ]
                  ],
                ),
              ],
            ),

            const SizedBox(height: 6),

            // =========================
            // DATE
            // =========================
            Text(
              _formatDate(order.createdAt),
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 13,
              ),
            ),

            const Divider(height: 24),

            // =========================
            // PRODUCTS
            // =========================
            if (order.items.isEmpty)
              const Text(
                'No products',
                style: TextStyle(
                  color: Colors.grey,
                ),
              )
            else
              ...order.items.map(
                (item) => _buildItem(item),
              ),

            const Divider(height: 24),

            // =========================
            // TOTAL
            // =========================
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'KHR ${order.total.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItem(OrderItem item) {
    final phone = item.phone;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // =========================
          // PRODUCT IMAGE
          // =========================
          Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.grey.shade200,
              ),
              child: Image.network(
                "${ApiUrl.image}/${phone.image}",
                fit: BoxFit.contain,
              )),

          const SizedBox(width: 12),

          // =========================
          // PRODUCT INFO
          // =========================
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  phone.name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${phone.ram} GB RAM • '
                  '${phone.storage} GB • '
                  '${phone.color}',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${item.quantity} × '
                  '\$${item.price.toStringAsFixed(2)}',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ),
          ),

          // =========================
          // SUBTOTAL
          // =========================
          Text(
            '\$${item.subtotal.toStringAsFixed(2)}',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} '
        '${date.hour.toString().padLeft(2, '0')}:'
        '${date.minute.toString().padLeft(2, '0')}';
  }
}
