import 'dart:async';

import 'package:flutter/material.dart';
import 'package:fronted_end/models/payment.dart';
import 'package:fronted_end/services/payment_service.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class PaymentScreen extends StatefulWidget {
  final Payment payment;
  final PaymentService paymentService;

  const PaymentScreen({
    super.key,
    required this.payment,
    required this.paymentService,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  late Payment payment;

  Timer? _timer;

  bool checking = false;

  @override
  void initState() {
    super.initState();

    payment = widget.payment;

    startChecking();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void startChecking() {
    _timer = Timer.periodic(
      const Duration(seconds: 5),
      (_) {
        checkPayment();
      },
    );
  }

  bool get isExpired {
    if (payment.expiresAt == null) {
      return false;
    }

    return DateTime.now().isAfter(payment.expiresAt!);
  }

  Future<void> checkPayment() async {
    if (isExpired) {
      _timer?.cancel();
      if (mounted) {
        setState(() {});
      }
      return;
    }
    if (checking) {
      return;
    }

    if (payment.status.toLowerCase() == 'paid') {
      _timer?.cancel();
      return;
    }

    if (payment.md5 == null) {
      return;
    }

    checking = true;

    try {
      final updatedPayment =
          await widget.paymentService.checkPayment(payment.md5!);

      if (!mounted) {
        return;
      }

      setState(() {
        payment = updatedPayment;
      });

      if (payment.status.toLowerCase() == 'paid') {
        _timer?.cancel();
      }
    } catch (e) {
      debugPrint('Payment check failed: $e');
    } finally {
      checking = false;
    }
  }

  Future<void> openBakong() async {
    if (payment.deeplink == null) {
      return;
    }

    final url = Uri.parse(payment.deeplink!);

    if (await canLaunchUrl(url)) {
      await launchUrl(
        url,
        mode: LaunchMode.externalApplication,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isPaid = payment.status.toLowerCase() == 'paid';

    final expired = isExpired;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '${payment.amount} ${payment.currency}',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            if (!isPaid && !expired && payment.qr != null)
              QrImageView(
                data: payment.qr!,
                size: 250,
              ),
            const SizedBox(height: 20),
            Text(
              isPaid
                  ? 'Payment Successful'
                  : expired
                      ? 'Payment Expired'
                      : 'Waiting for payment...',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            if (!isPaid && payment.deeplink != null)
              ElevatedButton(
                onPressed: openBakong,
                child: const Text('Pay with Bakong'),
              ),
          ],
        ),
      ),
    );
  }
}
