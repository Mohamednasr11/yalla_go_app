import 'package:flutter/material.dart';

import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/utils/url_launcher_helper.dart';
import 'package:yalla_go_app/yalla_go/features/customer/profile/presentation/widgets/setting_item_widget.dart';
import 'package:yalla_go_app/yalla_go/features/customer/profile/presentation/widgets/settings_group_widget.dart';

class SocialAccountsWidget extends StatelessWidget {
  const SocialAccountsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SettingsGroupWidget(
      title: 'Social Accounts',
      items: [
        SettingItemWidget(
          title: 'LinkedIn',
          onTap: () async {
            await UrlLauncherHelper().launchURL(
              'https://www.linkedin.com/in/mohamed-nasr-eldeen-3057b8240',
            );
          },
        ),
        Divider(
          height: 1,
          color: context.color.borderColor?.withValues(alpha: 0.5),
        ),
        SettingItemWidget(
          title: 'WhatsApp',
          onTap: () async {
            await UrlLauncherHelper().launchWhatsApp(
              '201096074334',
            );
          },
        ),
      ],
    );
  }
}
