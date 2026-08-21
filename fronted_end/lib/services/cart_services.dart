import 'dart:convert';

import 'package:fronted_end/pages/api_url.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class CartServices {

  static Future<http.Response> createOrder( Map<String, dynamic> orderData) async {
    SharedPreferences _prefs = await SharedPreferences.getInstance();
    String? token = _prefs.getString('token');
    final url = Uri.parse('${ApiUrl.url}/checkout');
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(orderData),
    );
    return response;
  }
}