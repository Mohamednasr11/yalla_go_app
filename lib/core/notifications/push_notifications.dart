import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:hive_ce/hive.dart';
import 'package:yalla_go_app/core/notifications/notification_helpers.dart';
import 'package:yalla_go_app/core/notifications/topics/customers_notifications.dart';
import 'package:yalla_go_app/core/service/di/service_locator.dart';
import 'package:yalla_go_app/core/service/shared_pref/shared_pref.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_notifications/'
    'presentation/NotificationsBloc/bloc.dart';

class PushNotifications {
  PushNotifications._();

  static const String _prefKey = 'is_subscribed_to_notifications';
  static ValueNotifier<bool> isSubscribed = ValueNotifier<bool>(false);

  /// Initialized the push notification service.
  static Future<void> init() async {
    try {
      debugPrint('--- PushNotifications.init() ENTERED ---');

      // 1. Load preference state
      final prefs = sl<SharedPref>();
      isSubscribed.value = prefs.getBoolean(_prefKey) ?? false;
      debugPrint('--- PushNotifications.init() 1: Prefs Loaded ---');

      debugPrint(
          '--- PushNotifications.init() 2: Setup Local Notifications ---');
      await NotificationHelpers.setupLocalNotifications();

      debugPrint('--- PushNotifications.init() 3: Get Initial Message ---');
      final initialMessage = await FirebaseMessaging.instance
          .getInitialMessage()
          .timeout(const Duration(seconds: 1), onTimeout: () => null);

      if (initialMessage != null) {
        final id = initialMessage.data['id']?.toString();
        await NotificationHelpers.navigateTo(id ?? '');
      }

      debugPrint('--- PushNotifications.init() 4: Setup Listeners ---');
      _setupMessageListeners();

      debugPrint('--- PushNotifications.init() 5: Get FCM Token ---');
      final token = await FirebaseMessaging.instance.getToken();
      debugPrint('--- FCM TOKEN: $token ---');

      debugPrint('--- PushNotifications.init() Completed Successfully ---');
    } on Exception catch (e, stack) {
      debugPrint('--- PushNotifications.init() Fatal Error: $e ---');
      debugPrint('Stack Trace: $stack');
    }
  }

  static void _setupMessageListeners() {
    // Foreground
    FirebaseMessaging.onMessage.listen((message) async {
      debugPrint('Foreground message received');
      final id = message.data['id']?.toString();
      if (id != null) {
        final unreadBox = Hive.box<String>('unread_notifications');
        await unreadBox.put(id, id);
        sl<NotificationsBloc>().add(const NotifGetAll());
      }
      await NotificationHelpers.showForegroundBanner(message);
    });

    // Background Click
    FirebaseMessaging.onMessageOpenedApp.listen((message) async {
      final id = message.data['id']?.toString();
      await NotificationHelpers.navigateTo(id ?? '');
    });

    // Background Service
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  }

  /// Toggle subscription (Used in Customer Settings UI)
  static Future<void> controlForSubscribe() async {
    try {
      final newValue = !isSubscribed.value;
      if (newValue) {
        final settings = await FirebaseMessaging.instance.requestPermission();
        if (settings.authorizationStatus == AuthorizationStatus.authorized) {
          await CustomersNotificationsTopic.subscribe();
          isSubscribed.value = true;
          await sl<SharedPref>().setBoolean(_prefKey, booleanValue: true);
        }
      } else {
        await CustomersNotificationsTopic.unsubscribe();
        isSubscribed.value = false;
        await sl<SharedPref>().setBoolean(_prefKey, booleanValue: false);
      }
    } on Exception catch (e) {
      debugPrint('Subscription toggle failed: $e');
    }
  }

  // Admin sending logic remains accessible via topics or helper
  static Future<void> sendTopicNotification({
    required String title,
    required String body,
    required String notificationId,
  }) async {
    await CustomersNotificationsTopic.send(
      title: title,
      body: body,
      notificationId: notificationId,
    );
  }
}

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  debugPrint('Background message received: ${message.messageId}');
}
