import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'dart:io';
import 'package:flutter/foundation.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _notifications = 
      FlutterLocalNotificationsPlugin();

  bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized) return;

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _notifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );

    // Request permissions for iOS - only on mobile platforms
    if (!kIsWeb && Platform.isIOS) {
      await _notifications
          .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin>()
          ?.requestPermissions(
            alert: true,
            badge: true,
            sound: true,
          );
    }

    _initialized = true;
  }

  void _onNotificationTapped(NotificationResponse response) {
    // Handle notification tap
    // You can navigate to specific screens based on payload
    print('Notification tapped: ${response.payload}');
  }

  Future<void> showNotification({
    required int id,
    required String title,
    required String body,
    String? payload,
  }) async {
    const androidDetails = AndroidNotificationDetails(
      'carmarket_channel',
      'CarMarket Notifications',
      channelDescription: 'Notifications for CarMarket app',
      importance: Importance.high,
      priority: Priority.high,
      showWhen: true,
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notifications.show(
      id,
      title,
      body,
      details,
      payload: payload,
    );
  }

  Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
    String? payload,
  }) async {
    // Note: For scheduled notifications, you might need additional setup
    // This is a basic implementation
    await showNotification(
      id: id,
      title: title,
      body: body,
      payload: payload,
    );
  }

  Future<void> cancelNotification(int id) async {
    await _notifications.cancel(id);
  }

  Future<void> cancelAllNotifications() async {
    await _notifications.cancelAll();
  }

  // Notification types
  Future<void> showReservationConfirmation({
    required String carName,
    required String reservationId,
  }) async {
    await showNotification(
      id: reservationId.hashCode,
      title: 'Reservation Confirmed! 🎉',
      body: 'Your reservation for $carName has been confirmed.',
      payload: 'reservation:$reservationId',
    );
  }

  Future<void> showPurchaseConfirmation({
    required String carName,
    required String purchaseId,
  }) async {
    await showNotification(
      id: purchaseId.hashCode,
      title: 'Purchase Successful! 🚗',
      body: 'Congratulations! You purchased $carName.',
      payload: 'purchase:$purchaseId',
    );
  }

  Future<void> showPickupReminder({
    required String carName,
    required DateTime pickupDate,
  }) async {
    await showNotification(
      id: DateTime.now().millisecondsSinceEpoch,
      title: 'Pick-up Reminder 📅',
      body: 'Don\'t forget to pick up $carName tomorrow!',
      payload: 'reminder:pickup',
    );
  }

  Future<void> showReturnReminder({
    required String carName,
    required DateTime returnDate,
  }) async {
    await showNotification(
      id: DateTime.now().millisecondsSinceEpoch,
      title: 'Return Reminder ⏰',
      body: 'Please return $carName by tomorrow.',
      payload: 'reminder:return',
    );
  }
}