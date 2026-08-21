

import 'package:flutter/material.dart';

class AppDialog {
  static Future<void> show(
      {required BuildContext context,
      required String title,
      required String message,
      required void Function() onPress,
      }) async {
    await showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text(title),
            content: Text(message),
            actions: [
              TextButton(
                  onPressed: onPress, 
              child: const Text("Ok")
              ),
            ],

          );
        });
  }
}
