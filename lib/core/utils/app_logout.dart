import 'package:flutter/material.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/routing/app_routes.dart';
import 'package:yalla_go_app/core/service/di/service_locator.dart';
import 'package:yalla_go_app/core/service/shared_pref/shared_pref.dart';
import 'package:yalla_go_app/yalla_go/features/customer/profile/presentation/bloc/profile_bloc.dart';

class AppLogout {
  factory AppLogout() => _instance;

  AppLogout._internal();

  static final AppLogout _instance = AppLogout._internal();

  Future<void> logout() async {
    final context = sl<GlobalKey<NavigatorState>>().currentState!.context;
    await SharedPref().remveUserIDAndUserTokenAndUserRole();
    
    if (sl.isRegistered<ProfileBloc>()) {
      await sl.resetLazySingleton<ProfileBloc>();
    }

    if (context.mounted) {
      await context.pushNamedAndRemoveUntil(AppRoutes.login, (route) => false);
    }
  }
}
