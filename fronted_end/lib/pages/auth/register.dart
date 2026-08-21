import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:fronted_end/models/user.dart';
import 'package:fronted_end/pages/dialog.dart';
import 'package:fronted_end/services/auth.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmedPassword = TextEditingController();

  bool isRegister = false;
  bool nameErr = false;
  bool mailErr = false;
  bool passErr = false;
  bool passErrConfirmed = false;

  @override
  void initState() {
    super.initState();
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   _PopUp();
    // });
  }

  final ImagePicker _picker = ImagePicker();
  XFile? _image;
  Future<void> pickImage(ImageSource source) async {
    final XFile? pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      setState(() {
        _image = pickedFile;
      });
      print(_image!.path);
    }
  }

  void _showImageSourceDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Choose Image'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Gallery'),
                onTap: () {
                  Navigator.pop(context);
                  pickImage(ImageSource.gallery);
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('Camera'),
                onTap: () {
                  Navigator.pop(context);
                  pickImage(ImageSource.camera);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> register() async {
    try {
      setState(() {
        isRegister = true;
      });
      final res = await AuthService.register(
          name: nameController.text,
          email: emailController.text,
          password: passwordController.text,
          password_confirmation: confirmedPassword.text,
          image: _image);
      if (res.statusCode == 201) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          AppDialog.show(
              context: context,
              title: "Registry",
              message: "Succeed",
              onPress: () {
                Navigator.pop(context);
              });
        });

        final logRes = await AuthService.login(
            email: emailController.text, password: passwordController.text);

        if (logRes.statusCode == 200) {
          final data = jsonDecode(logRes.body);
          String token = data['token'];
          SharedPreferences preferences = await SharedPreferences.getInstance();
          preferences.setString('token', token);
          await AuthService.setUser(User.fromJson(data['user']));
          context.go('/dashboard');
        }
      }

      if (res.statusCode == 422) {
        final dataErr = jsonDecode(res.data);
        if (dataErr['errors'] != null) {
          setState(() {
            nameErr = dataErr['errors']['name'] != null;
            mailErr = dataErr['errors']['email'] != null;
            passErr = dataErr['errors']['password'][1] != null;
            passErrConfirmed = dataErr['errors']['password'][0] != null;
          });
        }
      }
    } on DioException catch (e) {
      print('Status: ${e.response?.statusCode}');
      print('Body: ${e.response?.data}');
    } finally {
      setState(() {
        isRegister = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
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
                controller: nameController,
                decoration: InputDecoration(
                    labelText: 'Name',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    errorText: nameErr ? "Invalid name field" : null),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                    labelText: 'Email',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    errorText: mailErr ? "Invalid email field" : null),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: passwordController,
                decoration: InputDecoration(
                    labelText: 'Password',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    errorText: passErr ? "Invalid password field" : null),
                obscureText: true,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: confirmedPassword,
                decoration: InputDecoration(
                    labelText: 'Confirmed password',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    errorText: passErrConfirmed
                        ? "Password must be consistent"
                        : null),
                obscureText: true,
              ),
              const SizedBox(height: 16),
              TextButton(
                  onPressed: () {
                    _showImageSourceDialog();
                  },
                  child: const Text("Select your image.")),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                      onPressed: () {
                        context.go('/');
                      },
                      child: const Text('Login')),
                  ElevatedButton(
                    onPressed: () async {
                      // Handle registration logic here
                      // For demonstration, we'll just navigate to the login page
                      if (!isRegister) {
                        await register();
                      }
                    },
                    child: Text(isRegister ? "Loading..." : "register"),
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
