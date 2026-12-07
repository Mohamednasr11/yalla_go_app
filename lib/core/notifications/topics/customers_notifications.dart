import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:yalla_go_app/core/notifications/notification_helpers.dart';

class CustomersNotificationsTopic {
  static const String topicName = 'customers_notifications';

  /// Subscribe to receive notifications
  static Future<void> subscribe() async {
    try {
      await FirebaseMessaging.instance.subscribeToTopic(topicName);
      debugPrint('Subscribed to $topicName');
    } on Exception catch (e) {
      debugPrint('Subscription to $topicName failed: $e');
    }
  }

  /// Unsubscribe to stop receiving notifications
  static Future<void> unsubscribe() async {
    try {
      await FirebaseMessaging.instance.unsubscribeFromTopic(topicName);
      debugPrint('Unsubscribed from $topicName');
    } on Exception catch (e) {
      debugPrint('Unsubscription from $topicName failed: $e');
    }
  }

  /// Send notification to this specific topic (Admin Only)
  static Future<void> send({
    required String title,
    required String body,
    required String notificationId,
  }) async {
    await NotificationHelpers.sendTopicNotification(
      topic: topicName,
      title: title,
      body: body,
      notificationId: notificationId,
    );
  }
}
