class Payment {
  final int id;
  final int orderId;
  final double amount;
  final String currency;
  final String status;
  final String? qr;
  final String? md5;
  final String? deeplink;
  final DateTime? expiresAt;
  final DateTime? paidAt;

  Payment({
    required this.id,
    required this.orderId,
    required this.amount,
    required this.currency,
    required this.status,
    this.qr,
    this.md5,
    this.deeplink,
    this.expiresAt,
    this.paidAt,
  });

  factory Payment.fromJson(Map<String, dynamic> json) {
    return Payment(
      id: json['id'],
      orderId: json['order_id'],
      amount: double.parse(json['amount'].toString()),
      currency: json['currency'],
      status: json['status'],
      qr: json['qr'],
      md5: json['md5'],
      deeplink: json['deeplink'],
      expiresAt: json['expires_at'] != null
          ? DateTime.parse(json['expires_at'])
          : null,
      paidAt: json['paid_at'] != null
          ? DateTime.parse(json['paid_at'])
          : null,
    );
  }
}