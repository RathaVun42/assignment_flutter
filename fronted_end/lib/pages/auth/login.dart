import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fronted_end/models/user.dart';
import 'package:fronted_end/pages/dialog.dart';
import 'package:fronted_end/services/auth.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool isMailErr = false;
  bool isPassErr = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    bool loading = false;
    Future<void> login(BuildContext context) async {
      try {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) => const Center(
            child: CircularProgressIndicator(),
          ),
        );
        loading = true;
        setState(() {});
        final res = await AuthService.login(
            email: emailController.text, password: passwordController.text);
        if (context.mounted) {
          Navigator.pop(context);
        }
        if (res.statusCode == 200) {
          final data = jsonDecode(res.body);
          String token = data['token'];
          User user = User.fromJson(data['user']);
          // String image = data['user']['image'];
          SharedPreferences preferences = await SharedPreferences.getInstance();
          // preferences.setString('token', token);
          AuthService.setToken(token);
          // preferences.setString('image', "${ApiUrl.image}/$image");
          preferences.setString('user', jsonEncode(user.toJson()));
          // print("Saved image: ${preferences.getString('image')}");
          context.go('/dashboard');
        }
        loading = false;
        setState(() {});

        if (res.statusCode == 422) {
          final errBody = jsonDecode(res.body);
          if (errBody['errors'] != null) {
            if (errBody['errors']['email'] != null) {
              isMailErr = true;
              setState(() {});
            } else {
              isMailErr = false;
              setState(() {});
            }
            if (errBody['errors']['password'] != null) {
              isPassErr = true;
              setState(() {});
            } else {
              isPassErr = false;
              setState(() {});
            }
          }
        }
        if (res.statusCode == 401) {
          AppDialog.show(
              context: context,
              title: "Login",
              message: "Invalid crediantials",
              onPress: () {
                Navigator.pop(context);
              });
        }
      } catch (e) {
        Navigator.pop(context);
        AppDialog.show(
            context: context,
            title: "Server",
            message: "Loading failed",
            onPress: () {
              Navigator.pop(context);
            });
      } finally {
        loading = false;
        setState(() {});
      }
    }

    return Center(
      child: SizedBox(
        width: 300,
        child: Card(
            child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                    labelText: 'Email',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    errorText: isMailErr ? "Mail flield err" : null),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: passwordController,
                decoration: InputDecoration(
                    labelText: 'Password',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    errorText: isPassErr ? "Password field err" : null),
                obscureText: true,
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton(
                      onPressed: () {
                        context.go('/register');
                      },
                      child: const Text("Register")),
                  const SizedBox(
                    width: 16,
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      if (!loading) {
                        login(context);
                      }
                    },
                    child: const Text('Login'),
                  ),
                ],
              ),
            ],
          ),
        )),
      ),
    );
  }
}
