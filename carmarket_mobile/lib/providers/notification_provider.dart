import 'package:flutter/foundation.dart';
import '../models/notification.dart' as app_models;
import '../core/services/notification_service.dart';

class NotificationProvider with ChangeNotifier {
  final NotificationService _notificationService = NotificationService();
  
  List<app_models.AppNotification> _notifications = [];
  final bool _isLoading = false;
  int _unreadCount = 0;

  List<app_models.AppNotification> get notifications => _notifications;
  bool get isLoading => _isLoading;
  int get unreadCount => _unreadCount;
  
  List<app_models.AppNotification> get unreadNotifications =>
      _notifications.where((n) => !n.isRead).toList();

  NotificationProvider() {
    _initializeNotifications();
    _loadMockNotifications();
  }

  Future<void> _initializeNotifications() async {
    await _notificationService.initialize();
  }

  // Load notifications (mock data for now)
  void _loadMockNotifications() {
    _notifications = [
      app_models.AppNotification(
        id: '1',
        title: 'Welcome to CarMarket Pro! 👋',
        body: 'Start browsing our amazing collection of cars.',
        type: 'general',
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
        isRead: false,
      ),
    ];
    _updateUnreadCount();
    notifyListeners();
  }

  // Add notification
  void addNotification(app_models.AppNotification notification) {
    _notifications.insert(0, notification);
    _updateUnreadCount();
    notifyListeners();

    // Show local notification
    _notificationService.showNotification(
      id: notification.id.hashCode,
      title: notification.title,
      body: notification.body,
      payload: '${notification.type}:${notification.id}',
    );
  }

  // Mark as read
  void markAsRead(String notificationId) {
    final index = _notifications.indexWhere((n) => n.id == notificationId);
    if (index != -1) {
      _notifications[index] = _notifications[index].copyWith(isRead: true);
      _updateUnreadCount();
      notifyListeners();
    }
  }

  // Mark all as read
  void markAllAsRead() {
    _notifications = _notifications.map((n) => n.copyWith(isRead: true)).toList();
    _updateUnreadCount();
    notifyListeners();
  }

  // Delete notification
  void deleteNotification(String notificationId) {
    _notifications.removeWhere((n) => n.id == notificationId);
    _updateUnreadCount();
    notifyListeners();
  }

  // Clear all notifications
  void clearAll() {
    _notifications.clear();
    _updateUnreadCount();
    notifyListeners();
  }

  void _updateUnreadCount() {
    _unreadCount = _notifications.where((n) => !n.isRead).length;
  }

  // Notification helpers for different events
  void notifyReservationCreated(String carName, String reservationId) {
    final notification = app_models.AppNotification(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: 'Reservation Confirmed! 🎉',
      body: 'Your reservation for $carName has been confirmed.',
      type: 'reservation',
      createdAt: DateTime.now(),
      data: {'reservationId': reservationId},
    );
    addNotification(notification);
  }

  void notifyReservationCancelled(String carName) {
    final notification = app_models.AppNotification(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: 'Reservation Cancelled',
      body: 'Your reservation for $carName has been cancelled.',
      type: 'reservation',
      createdAt: DateTime.now(),
    );
    addNotification(notification);
  }

  void notifyPurchaseCompleted(String carName, String purchaseId) {
    final notification = app_models.AppNotification(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: 'Purchase Successful! 🚗',
      body: 'Congratulations! You successfully purchased $carName.',
      type: 'purchase',
      createdAt: DateTime.now(),
      data: {'purchaseId': purchaseId},
    );
    addNotification(notification);
  }

  void notifyPickupReminder(String carName, DateTime pickupDate) {
    final notification = app_models.AppNotification(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: 'Pick-up Reminder 📅',
      body: 'Don\'t forget to pick up $carName tomorrow!',
      type: 'reminder',
      createdAt: DateTime.now(),
    );
    addNotification(notification);

    // Schedule actual notification for tomorrow
    _notificationService.showPickupReminder(
      carName: carName,
      pickupDate: pickupDate,
    );
  }

  void notifyReturnReminder(String carName, DateTime returnDate) {
    final notification = app_models.AppNotification(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: 'Return Reminder ⏰',
      body: 'Please return $carName by tomorrow.',
      type: 'reminder',
      createdAt: DateTime.now(),
    );
    addNotification(notification);

    // Schedule actual notification for tomorrow
    _notificationService.showReturnReminder(
      carName: carName,
      returnDate: returnDate,
    );
  }
}