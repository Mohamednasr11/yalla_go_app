import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:googleapis_auth/auth_io.dart' as auth;
import 'package:yalla_go_app/core/routing/app_routes.dart';
import 'package:yalla_go_app/core/service/di/service_locator.dart';

class NotificationHelpers {
  static final FlutterLocalNotificationsPlugin _localPlugin =
      FlutterLocalNotificationsPlugin();

  /// Initialize local notification plugin
  static Future<void> setupLocalNotifications() async {
    // 1. Create Android Channel (Required for Android 8+)
    const channel = AndroidNotificationChannel(
      'yalla_go_channel',
      'Yalla Go Notifications',
      description: 'This channel is used for important notifications.',
      importance: Importance.max,
    );

    await _localPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(channel);

    // 2. Init settings
    const androidSettings = AndroidInitializationSettings('ic_notification');
    const iosSettings = DarwinInitializationSettings();
    const settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _localPlugin.initialize(
      settings,
      onDidReceiveNotificationResponse: (details) async {
        if (details.payload != null) {
          await navigateTo(details.payload!);
        }
      },
      onDidReceiveBackgroundNotificationResponse: notificationTapBackground,
    );
  }

  /// MUST be a top-level or static method for background handling
  @pragma('vm:entry-point')
  static void notificationTapBackground(NotificationResponse details) {
    if (details.payload != null) {
      debugPrint('Background notification tapped: ${details.payload}');
      // Note: Full navigation here might require re-initializing components
      // if the app was killed. For now, we log it.
    }
  }

  /// Show a banner when app is in foreground
  static Future<void> showForegroundBanner(RemoteMessage message) async {
    if (message.notification == null) return;

    const androidDetail = AndroidNotificationDetails(
      'yalla_go_channel',
      'Yalla Go Notifications',
      importance: Importance.max,
      priority: Priority.high,
      icon: 'ic_notification',
    );

    await _localPlugin.show(
      message.notification!.hashCode,
      message.notification!.title,
      message.notification!.body,
      const NotificationDetails(android: androidDetail),
      payload: message.data['id']?.toString() ?? 'no_data',
    );
  }

  /// Global navigation handler
  static Future<void> navigateTo(String data) async {
    final context = sl<GlobalKey<NavigatorState>>().currentContext;
    if (context != null) {
      await Navigator.pushNamed(
        context,
        AppRoutes.customerNotifications,
        arguments: data,
      );
    }
  }

  /// HTTP v1 Access Token Generator
  static Future<String> _getAccessToken() async {
    final serviceAccountJson = await rootBundle.loadString(
      'assets/service-account.json',
    );
    final accountCredentials = auth.ServiceAccountCredentials.fromJson(
      serviceAccountJson,
    );
    final scopes = ['https://www.googleapis.com/auth/firebase.messaging'];
    final client = await auth.clientViaServiceAccount(
      accountCredentials,
      scopes,
    );
    final accessToken = client.credentials.accessToken.data;
    client.close();
    return accessToken;
  }

  /// Send Notification via HTTP v1
  static Future<void> sendTopicNotification({
    required String topic,
    required String title,
    required String body,
    required String notificationId,
  }) async {
    try {
      final accessToken = await _getAccessToken();
      const projectId = 'yalla-go-medo';
      const url =
          'https://fcm.googleapis.com/v1/projects/$projectId/messages:send';

      final response = await Dio().post<dynamic>(
        url,
        options: Options(
          headers: {
            'Authorization': 'Bearer $accessToken',
            'Content-Type': 'application/json',
          },
        ),
        data: {
          'message': {
            'topic': topic,
            'notification': {'title': title, 'body': body},
            'android': {
              'priority': 'high',
              'notification': {
                'click_action': 'FLUTTER_NOTIFICATION_CLICK',
                'channel_id': 'yalla_go_channel',
              },
            },
            'data': {
              'click_action': 'FLUTTER_NOTIFICATION_CLICK',
              'id': notificationId,
              'status': 'done',
            },
          },
        },
      );
      debugPrint('--- FCM Server Response: ${response.data} ---');
      debugPrint('Notification sent successfully: ${response.data}');
    } on Exception catch (e) {
      debugPrint('HTTP v1 Send failed: $e');
    }
  }
}
