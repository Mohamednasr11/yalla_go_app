import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:yalla_go_app/core/notifications/push_notifications.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  void initState() {
    super.initState();
    FirebaseMessaging.instance.requestPermission();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Customer Settings'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ValueListenableBuilder<bool>(
              valueListenable: PushNotifications.isSubscribed,
              builder: (context, isSubscribed, _) {
                return Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: SwitchListTile(
                    secondary: Icon(
                      isSubscribed
                          ? Icons.notifications_active
                          : Icons.notifications_off,
                      color: isSubscribed
                          ? Theme.of(context).colorScheme.primary
                          : Colors.grey,
                    ),
                    title: const Text(
                      'Receive Notifications',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: const Text('Get the latest updates and offers'),
                    value: isSubscribed,
                    onChanged: (value) async {
                      await PushNotifications.controlForSubscribe();
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
