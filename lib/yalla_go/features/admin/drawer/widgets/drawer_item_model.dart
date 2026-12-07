import 'package:flutter/material.dart';

class DrawerItemModel {
  const DrawerItemModel({
    required this.iconPath,
    required this.labelKey,
    required this.page,
  });

  final String labelKey;
  final String iconPath;
  final Widget page;
}
