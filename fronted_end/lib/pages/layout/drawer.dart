import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fronted_end/models/user.dart';
import 'package:fronted_end/pages/api_url.dart';
import 'package:fronted_end/route/app_url.dart';
import 'package:fronted_end/services/auth.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MainDrawer extends StatefulWidget {
  MainDrawer({super.key});
  @override
  State<MainDrawer> createState() => _MainDrawerState();
}

class _MainDrawerState extends State<MainDrawer> {
  // String? image;
  User? user;

  Future<void> getImage() async {
    final prefs = await SharedPreferences.getInstance();
    // final img = prefs.getString('image');
    final preUser = prefs.getString('user');
    setState(() {
      // image = img;
      user = User.fromJson(jsonDecode(preUser!));
    });
    // print('image ====== $img');
    // print('img user ${user?.image}');
  }

  @override
  void initState() {
    super.initState();
    getImage();
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Align(
                alignment: Alignment.topRight,
                child: IconButton(
                    onPressed: () async {
                      await AuthService.logout();
                      context.go('/');
                    },
                    icon: const Icon(Icons.output))),
            if (user?.image == null)
              const SizedBox(
                height: 120,
                width: 120,
                child: CircularProgressIndicator(),
              )
            else
              Image.network(
                '${ApiUrl.image}/${user?.image}',
                height: 120,
                width: 120,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  print("Image error: $error");
                  return const Icon(Icons.person, size: 120);
                },
              ),
            Text(user?.name ?? 'Unknown'),
            Text(user?.email ?? 'Unknown'),
            const SizedBox(
              height: 26,
            ),
            Container(
              alignment: Alignment.centerLeft,
              width: 300,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  // GestureDetector(
                  //   onTap: () {
                  //     print("Tapped");
                  //   },
                  //   child: const Text("Change password"),
                  // ),
                  // const Divider(),
                  GestureDetector(
                    onTap: () {
                      context.go(AppURL.history);
                    },
                    child: const Text("My order history"),
                  ),
                  const Divider(),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
