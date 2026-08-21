import 'dart:convert';

import 'package:fronted_end/models/order.dart';
import 'package:fronted_end/pages/api_url.dart';
import 'package:fronted_end/services/auth.dart';
import 'package:http/http.dart' as http;

class OrderServices {
  static Future<List<Order>> getOrders() async {
    try {
      final token = await AuthService.getToken();
      final response = await http.get(
        Uri.parse('${ApiUrl.url}/orders'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        return data.map((item) => Order.fromJson(item)).toList();
      }
    } catch (e) {
      throw Exception(e.toString());
    }
    throw Exception("Can't fetch order");
  }

  static Future<http.Response> cancelOrder(int id) async {
    final token = await AuthService.getToken();
    final res =
        await http.delete(Uri.parse('${ApiUrl.url}/order/${id}'), headers: {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    });
    return res;
  }

  // String getToken() async {
  //   return await AuthService.getToken();
  // }
}
