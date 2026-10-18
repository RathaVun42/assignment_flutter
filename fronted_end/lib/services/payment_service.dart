import 'package:dio/dio.dart';
import 'package:fronted_end/pages/api_url.dart';
import 'package:fronted_end/route/app_url.dart';
import '../models/payment.dart';

class PaymentService {
  final Dio dio = Dio();

  Future<Payment> createPayment(int orderId) async {
    final response = await dio.post(
      '${ApiUrl.url}/payments',
      data: {
        'order_id': orderId,
      },
    );

    return Payment.fromJson(response.data);
  }

  Future<Payment> checkPayment(String md5) async {
    final response = await dio.post(
      '${ApiUrl.url}/payments/check',
      data: {
        'md5': md5,
      },
    );

    return Payment.fromJson(response.data);
  }
}