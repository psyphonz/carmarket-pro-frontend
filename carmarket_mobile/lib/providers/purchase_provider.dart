import 'package:flutter/foundation.dart';
import '../models/purchase.dart';
import '../models/car.dart';
import '../core/services/api_service.dart';
import '../config/constants.dart';

class PurchaseProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  final List<Purchase> _purchases = [];
  bool _isLoading = false;
  String? _error;
  Purchase? _currentPurchase;

  // Callback for notifications
  Function(String, String)? onPurchaseCompleted;

  List<Purchase> get purchases => _purchases;
  bool get isLoading => _isLoading;
  String? get error => _error;
  Purchase? get currentPurchase => _currentPurchase;

  // Create purchase (initiate payment)
  Future<bool> createPurchase({
    required Car car,
    required String paymentMethod,
    Map<String, dynamic>? shippingAddress,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // TODO: Replace with real API call and Stripe/PayPal integration
      // final response = await _apiService.post(
      //   AppConstants.purchasesEndpoint,
      //   data: {
      //     'carId': car.id,
      //     'paymentMethod': paymentMethod,
      //     'totalPrice': car.price,
      //     'shippingAddress': shippingAddress,
      //   },
      // );

      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // Simulate payment processing
      final success = await _processPayment(paymentMethod, car.price);

      if (success) {
        // Create purchase record
        final purchase = Purchase(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          userId: 'current_user_id',
          carId: car.id,
          car: car,
          totalPrice: car.price,
          paymentMethod: paymentMethod,
          paymentStatus: 'completed',
          transactionId: 'TXN${DateTime.now().millisecondsSinceEpoch}',
          purchaseDate: DateTime.now(),
          shippingAddress: shippingAddress,
        );

        _currentPurchase = purchase;
        _purchases.insert(0, purchase);
        _isLoading = false;
        notifyListeners();
        
        // Trigger notification callback
        onPurchaseCompleted?.call(car.displayName, purchase.id);
        
        return true;
      } else {
        _error = 'Payment failed. Please try again.';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Simulate payment processing
  Future<bool> _processPayment(String method, double amount) async {
    // Simulate Stripe/PayPal API call
    await Future.delayed(const Duration(seconds: 1));
    
    // 95% success rate for demo
    return DateTime.now().millisecond % 20 != 0;
  }

  // Load user purchases
  Future<void> loadPurchases() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // TODO: Replace with real API call
      // final response = await _apiService.get(
      //   AppConstants.purchasesEndpoint,
      // );

      // Simulate API call
      await Future.delayed(const Duration(milliseconds: 500));

      // Keep existing mock purchases
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Get purchase by ID
  Purchase? getPurchaseById(String id) {
    try {
      return _purchases.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }

  // Clear current purchase
  void clearCurrentPurchase() {
    _currentPurchase = null;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}