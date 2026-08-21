import 'package:flutter/material.dart';
import 'package:fronted_end/services/auth.dart';
import 'package:go_router/go_router.dart';

class Logout extends StatefulWidget {
  const Logout({super.key});

  @override
  State<Logout> createState() => _LogoutState();
}

class _LogoutState extends State<Logout> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    AuthService.logout();
    context.go('/');
  }

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('logging out'),
    );
  }
}
