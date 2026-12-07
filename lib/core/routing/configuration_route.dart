import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yalla_go_app/core/app_cubit/UploadImage/cubit/upload_image_cubit.dart';
import 'package:yalla_go_app/core/routing/app_routes.dart';
import 'package:yalla_go_app/core/routing/base_route.dart';
import 'package:yalla_go_app/core/service/di/service_locator.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_notifications/presentation/screens/add_notification_screen.dart';
import 'package:yalla_go_app/yalla_go/features/admin/home_admin/presentation/home_admin_screen.dart';
import 'package:yalla_go_app/yalla_go/features/auth/bloc/auth_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/auth/presentation/screens/login.dart';
import 'package:yalla_go_app/yalla_go/features/auth/presentation/screens/sign_up.dart';
import 'package:yalla_go_app/yalla_go/features/customer/MainScreen/presentation/screens/main_screen.dart';
import 'package:yalla_go_app/yalla_go/features/customer/MainScreen/presentation/screens/new_screen.dart';
import 'package:yalla_go_app/yalla_go/features/customer/notifications/presentation/screens/customer_notifications_screen.dart';
import 'package:yalla_go_app/yalla_go/features/customer/profile/presentation/screen/profile_screen.dart';
import 'package:yalla_go_app/yalla_go/features/customer/profile/presentation/widgets/edit_info_screen.dart';

import 'package:yalla_go_app/yalla_go/features/splash/presentation/screens/splash_screen.dart';

class ConfigurationRoute {
  static Route<void> onGenerateRoute(RouteSettings settings) {
    final name = settings.name;
    switch (name) {
      case AppRoutes.splash:
        return BaseRoute(
          settings: settings,
          page: const SplashScreen(),
        );
      case AppRoutes.login:
        return BaseRoute(
          settings: settings,
          page: BlocProvider(
            create: (context) => sl<AuthBloc>(),
            child: const LoginScreen(),
          ),
        );
      case AppRoutes.admin:
        return BaseRoute(
          settings: settings,
          page: BlocProvider(
            create: (context) => sl<AuthBloc>(),
            child: const HomeAdminScreen(),
          ),
        );
      case AppRoutes.customer:
        return BaseRoute( page: const MainScreen());
      case AppRoutes.newScreen:
        return BaseRoute(settings: settings, page: const NewScreen());
      case AppRoutes.editInfo:
        return BaseRoute(
          settings: settings,
          page: const EditInfoScreen(),
        );
      case AppRoutes.addNotification:
        return BaseRoute(
          settings: settings,
          page: const AddNotificationScreen(),
        );
      case AppRoutes.profile:
        return BaseRoute(
          settings: settings,
          page: const ProfileScreen(),
        );
      case AppRoutes.customerNotifications:
        return BaseRoute(
          settings: settings,
          page: const CustomerNotificationsScreen(),
        );
      case AppRoutes.signUp:
        return BaseRoute(
          settings: settings,
          page: MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => sl<UploadImageCubit>()),
              BlocProvider(create: (context) => sl<AuthBloc>()),
            ],
            child: const SignUpScreen(),
          ),
        );
      default:
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => Scaffold(
            body: Center(
              child: Text('No Page Found: ${settings.name}'),
            ),
          ),
        );
    }
  }
}
