import 'package:flutter/cupertino.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:yalla_go_app/core/language_settings/app_localization.dart';

class AppInfo {
  const AppInfo._();

  static Future<String> getAppVersion(BuildContext context) async {
    var buildNumberText = '';
    final localization = AppLocalization.of(context);
    final isEnglish = localization?.isEnglishLocale ?? true;

    if (isEnglish) {
      final packageInfo = await PackageInfo.fromPlatform();
      buildNumberText = '${packageInfo.version}  (${packageInfo.buildNumber})';
    } else {
      final packageInfo = await PackageInfo.fromPlatform();
      buildNumberText = '${packageInfo.buildNumber}.${packageInfo.version}';
    }
    return buildNumberText;
  }
}
