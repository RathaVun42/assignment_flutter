import 'package:flutter/material.dart';
import 'package:fronted_end/models/product.dart';
import 'package:fronted_end/pages/product/product_detail.dart';

class ProductDetailDialog {
  static Future<void> ShowDetail(
      {required BuildContext context,
      required Product pro,
      }) async {
    await showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            backgroundColor: Colors.transparent,
            child: Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              child: SizedBox(
                  child: ProductDetail(
                product: pro,
                
              )),
            ),
          );
        });
  }
}
