import 'package:flutter/material.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_notifications/data/'
    'model/notifications_model.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_notifications/'
    'presentation/widgets/add_notifications_body.dart';

class AddNotificationScreen extends StatelessWidget {
  const AddNotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notification =
        ModalRoute.of(context)?.settings.arguments as NotificationsModel?;

    return AddNotificationScreenBody(notificationsModel: notification);
  }
}
