import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class UrlLauncherHelper {
  factory UrlLauncherHelper() => _instance;

  UrlLauncherHelper._internal();

  static final UrlLauncherHelper _instance = UrlLauncherHelper._internal();

  Future<void> launchURL(String url) async {
    final uri = Uri.parse(url);
    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        debugPrint('Could not launch $url');
      }
    } on Exception catch (e) {
      debugPrint('Error launching URL: $e');
    }
  }

  Future<void> launchWhatsApp(String phoneNumber) async {
    final url = 'https://wa.me/$phoneNumber';
    await launchURL(url);
  }
}
