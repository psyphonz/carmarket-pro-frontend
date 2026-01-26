import 'car.dart';

class Purchase {
  final String id;
  final String userId;
  final String carId;
  final Car? car;
  final double totalPrice;
  final String paymentMethod; // card, paypal
  final String paymentStatus; // pending, completed, failed
  final String? transactionId;
  final DateTime purchaseDate;
  final Map<String, dynamic>? shippingAddress;

  Purchase({
    required this.id,
    required this.userId,
    required this.carId,
    this.car,
    required this.totalPrice,
    required this.paymentMethod,
    required this.paymentStatus,
    this.transactionId,
    required this.purchaseDate,
    this.shippingAddress,
  });

  factory Purchase.fromJson(Map<String, dynamic> json) {
    return Purchase(
      id: json['id'] ?? json['_id'] ?? '',
      userId: json['userId'] ?? '',
      carId: json['carId'] ?? '',
      car: json['car'] != null ? Car.fromJson(json['car']) : null,
      totalPrice: (json['totalPrice'] ?? 0).toDouble(),
      paymentMethod: json['paymentMethod'] ?? 'card',
      paymentStatus: json['paymentStatus'] ?? 'pending',
      transactionId: json['transactionId'],
      purchaseDate: json['purchaseDate'] != null
          ? DateTime.parse(json['purchaseDate'])
          : DateTime.now(),
      shippingAddress: json['shippingAddress'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'carId': carId,
      'totalPrice': totalPrice,
      'paymentMethod': paymentMethod,
      'paymentStatus': paymentStatus,
      'transactionId': transactionId,
      'purchaseDate': purchaseDate.toIso8601String(),
      'shippingAddress': shippingAddress,
    };
  }

  bool get isPending => paymentStatus == 'pending';
  bool get isCompleted => paymentStatus == 'completed';
  bool get isFailed => paymentStatus == 'failed';
}