import 'dart:convert';

import 'package:fronted_end/models/product.dart';
import 'package:fronted_end/pages/api_url.dart';
import 'package:http/http.dart' as http;

class ProductServices {
  Future<List<Product>> getProducts() async {
    final res = await http.get(Uri.parse('${ApiUrl.url}/phones'));
    if (res.statusCode == 200) {
      final List data = jsonDecode(res.body);
      return data.map((item) => Product.fromJson(item)).toList();
    }
    throw Exception("Failed to load products");
  }

  Future<List<Product>> searchPhones(String keyword) async {
    final url = Uri.parse('${ApiUrl.url}/phones/search').replace(
      queryParameters: {
        'search': keyword,
      },
    );

    final response = await http.get(url);
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((item) => Product.fromJson(item)).toList();
    }
    throw Exception('Product not found');
  }
}
