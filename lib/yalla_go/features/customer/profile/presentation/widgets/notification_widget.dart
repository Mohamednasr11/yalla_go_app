import 'package:flutter/material.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/core/notifications/push_notifications.dart';
import 'package:yalla_go_app/yalla_go/features/customer/profile/presentation/widgets/setting_item_widget.dart';

class NotificationWidget extends StatelessWidget {
  const NotificationWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: PushNotifications.isSubscribed,
      builder: (context, isSubscribed, _) {
        return SettingItemWidget(
          icon: isSubscribed
              ? Icons.notifications_active_rounded
              : Icons.notifications_none_rounded,
          title: context.tr(AppKeys.notifications),
          trailing: Switch.adaptive(
            value: isSubscribed,
            activeThumbColor: context.color.primaryLight,
            onChanged: (value) async {
              await PushNotifications.controlForSubscribe();
            },
          ),
          onTap: () async {
            await PushNotifications.controlForSubscribe();
          },
        );
      },
    );
  }
}
