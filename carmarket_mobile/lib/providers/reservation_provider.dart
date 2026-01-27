import 'package:flutter/foundation.dart';
import '../models/reservation.dart';
import '../models/car.dart';
import '../core/services/api_service.dart';
import '../config/constants.dart';

// Import will be handled by the app when provider is used with context
class ReservationProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  List<Reservation> _reservations = [];
  bool _isLoading = false;
  String? _error;

  // Callback for notifications (set from app level)
  Function(String, String)? onReservationCreated;
  Function(String)? onReservationCancelled;

  List<Reservation> get reservations => _reservations;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Create reservation
  Future<bool> createReservation({
    required Car car,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Calculate total price
      final days = endDate.difference(startDate).inDays;
      final totalPrice = (car.rentalPricePerDay ?? 0) * days;

      // TODO: Replace with real API call
      // final response = await _apiService.post(
      //   AppConstants.reservationsEndpoint,
      //   data: {
      //     'carId': car.id,
      //     'startDate': startDate.toIso8601String(),
      //     'endDate': endDate.toIso8601String(),
      //     'totalPrice': totalPrice,
      //   },
      // );

      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      // Create mock reservation
      final reservation = Reservation(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        userId: 'current_user_id',
        carId: car.id,
        car: car,
        startDate: startDate,
        endDate: endDate,
        totalPrice: totalPrice,
        status: 'pending',
        paymentStatus: 'pending',
        createdAt: DateTime.now(),
      );

      _reservations.insert(0, reservation);
      _isLoading = false;
      notifyListeners();
      
      // Trigger notification callback
      onReservationCreated?.call(car.displayName, reservation.id);
      
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Load user reservations
  Future<void> loadReservations() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // TODO: Replace with real API call
      // final response = await _apiService.get(
      //   AppConstants.reservationsEndpoint,
      // );

      // Simulate API call
      await Future.delayed(const Duration(milliseconds: 500));

      // For now, keep existing mock reservations
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Cancel reservation
  Future<bool> cancelReservation(String reservationId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // TODO: Replace with real API call
      // await _apiService.put(
      //   '${AppConstants.reservationsEndpoint}/$reservationId/cancel',
      // );

      await Future.delayed(const Duration(milliseconds: 500));

      _reservations = _reservations.map((r) {
        if (r.id == reservationId) {
          return Reservation(
            id: r.id,
            userId: r.userId,
            carId: r.carId,
            car: r.car,
            startDate: r.startDate,
            endDate: r.endDate,
            totalPrice: r.totalPrice,
            status: 'cancelled',
            paymentStatus: r.paymentStatus,
            createdAt: r.createdAt,
          );
        }
        return r;
      }).toList();

      _isLoading = false;
      notifyListeners();
      
      // Trigger notification callback
      final cancelledReservation = _reservations.firstWhere((r) => r.id == reservationId);
      onReservationCancelled?.call(cancelledReservation.car?.displayName ?? 'Car');
      
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Calculate rental price
  double calculateRentalPrice(Car car, DateTime startDate, DateTime endDate) {
    final days = endDate.difference(startDate).inDays;
    return (car.rentalPricePerDay ?? 0) * days;
  }

  // Check if dates are valid
  bool isValidDateRange(DateTime startDate, DateTime endDate) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    
    // Start date must be today or future
    if (startDate.isBefore(today)) return false;
    
    // End date must be after start date
    if (endDate.isBefore(startDate) || endDate.isAtSameMomentAs(startDate)) {
      return false;
    }
    
    return true;
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}