import 'package:flutter/material.dart';
import 'package:fronted_end/pages/layout/bottomAppBar.dart';
import 'package:fronted_end/pages/layout/drawer.dart';

class MainLayout extends StatelessWidget {
  const MainLayout({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 97, 205, 255),
        title: const Text("M-Smart phone",
        style: TextStyle(
          color: Color.fromARGB(255, 255, 255, 255)
        ),),
      ),
      drawer: MainDrawer(),
      bottomNavigationBar: MainBottomAppBar(
        parentContext: context,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: child,
      ),
      // bottomSheet: Container(
      //   height: 70,
      //   color: Colors.orange,
      //   child: const Center(
      //     child: Text("Checkout"),
      //   ),
      // ),
    );
  }
}
