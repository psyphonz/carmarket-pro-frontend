import 'car.dart';

class Reservation {
  final String id;
  final String userId;
  final String carId;
  final Car? car;
  final DateTime startDate;
  final DateTime endDate;
  final double totalPrice;
  final String status; // pending, confirmed, completed, cancelled
  final String? paymentStatus;
  final DateTime createdAt;

  Reservation({
    required this.id,
    required this.userId,
    required this.carId,
    this.car,
    required this.startDate,
    required this.endDate,
    required this.totalPrice,
    required this.status,
    this.paymentStatus,
    required this.createdAt,
  });

  factory Reservation.fromJson(Map<String, dynamic> json) {
    return Reservation(
      id: json['id'] ?? json['_id'] ?? '',
      userId: json['userId'] ?? '',
      carId: json['carId'] ?? '',
      car: json['car'] != null ? Car.fromJson(json['car']) : null,
      startDate: DateTime.parse(json['startDate']),
      endDate: DateTime.parse(json['endDate']),
      totalPrice: (json['totalPrice'] ?? 0).toDouble(),
      status: json['status'] ?? 'pending',
      paymentStatus: json['paymentStatus'],
      createdAt: json['createdAt'] != null 
          ? DateTime.parse(json['createdAt']) 
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'carId': carId,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
      'totalPrice': totalPrice,
      'status': status,
      'paymentStatus': paymentStatus,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  int get durationInDays => endDate.difference(startDate).inDays;
  
  bool get isPending => status == 'pending';
  bool get isConfirmed => status == 'confirmed';
  bool get isCompleted => status == 'completed';
  bool get isCancelled => status == 'cancelled';
}