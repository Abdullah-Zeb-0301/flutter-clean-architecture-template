import 'dart:async';
import 'dart:convert';
// No Platform checks needed here; permissions are handled centrally

import 'package:flutter/cupertino.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:muebly/core/notifications/firebase_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;

class LocalNotificationService {
  factory LocalNotificationService() {
    return _instance;
  }

  LocalNotificationService._internal();

  static final LocalNotificationService _instance =
      LocalNotificationService._internal();

  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  Future<void> initializeLocalNotifications() async {
    tz.initializeTimeZones();

    // Setup notification channel for Android
    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher', // Black color
    );

    const darwinInitializationSettings = DarwinInitializationSettings();

    const initializationSettings = InitializationSettings(
      android: androidSettings,
      iOS: darwinInitializationSettings,
    );

    await flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: _onDidReceiveNotificationResponse,
    );

    // Do not request notification permission here; centralize via PermissionManager
  }

  Future<void> _onDidReceiveNotificationResponse(
    NotificationResponse notificationResponse,
  ) async {
    final payload = notificationResponse.payload;

    if (payload == null) {
      debugPrint('No payload in notification response.');
      return;
    }

    try {
      final decodedPayload = json.decode(payload) as Map<String, dynamic>;
      debugPrint('Parsed payload: $decodedPayload');
      FirebaseNotificationService().navigationStreamController.add(
        decodedPayload,
      );
    } catch (e) {
      debugPrint('Error parsing notification payload: $e');
    }
  }

  Future<void> sendLocalNotification(
    String? title,
    String? body,
    String payload,
  ) async {
    const androidNotificationDetails = AndroidNotificationDetails(
      'rentmebeachId',
      'rentmebeach',
      channelDescription: 'rentmebeach',
      importance: Importance.max,
      priority: Priority.high,
      ticker: 'ticker',
    );

    const notificationDetails = NotificationDetails(
      android: androidNotificationDetails,
      iOS: DarwinNotificationDetails(),
    );
    await flutterLocalNotificationsPlugin.show(
      0,
      title,
      body,
      notificationDetails,
      payload: payload,
    );
  }
}
