import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:fronted_end/models/user.dart';
import 'package:fronted_end/pages/api_url.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dio/dio.dart' as dio;

class AuthService {
  static const String baseUrl = ApiUrl.url;
  static Future<http.Response> login(
      {required String email, required String password}) async {
    return await http.post(Uri.parse("$baseUrl/login"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "password": password}));
  }

  static Future<dio.Response> register(
      {required String name,
      required String email,
      required String password,
      required String password_confirmation,
      XFile? image}) async {
    final formData = dio.FormData.fromMap({
      'name': name,
      'email': email,
      'password': password,
      'password_confirmation' :password_confirmation,
      if(image != null)
      'image': dio.MultipartFile.fromBytes(
        await image.readAsBytes(),
        filename: image.name
        ),
    });

    return await Dio().post(
      '${ApiUrl.url}/register',
      data: formData,
    );
    // return await http.post(Uri.parse("$baseUrl/register"),
    //     body: jsonEncode({"name": name, 'email': email, 'password': password}),
    //     headers: {"Content-Type": "application/json"}
    //     );
  }
  static Future<void> setToken(String token) async{
    SharedPreferences preferences = await SharedPreferences.getInstance();
      preferences.setString('token', token);
  }
  static Future<void> setUser(User user) async{
    SharedPreferences preferences = await SharedPreferences.getInstance();
    preferences.setString('user', jsonEncode(user.toJson()));
  }
  static Future<String?> getToken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString("token");
  }

  static Future logout() async {
    String? token = await getToken();
    await http.post(
      Uri.parse("$baseUrl/logout"),
      headers: {"Authorization": "Bearer $token", "Accept": "application/json"},
    );
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove("token");
  }
}
