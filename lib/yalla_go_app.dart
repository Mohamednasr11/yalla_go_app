import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:yalla_go_app/core/app_cubit/app_cubit.dart';
import 'package:yalla_go_app/core/app_cubit/bloc_observer.dart';
import 'package:yalla_go_app/core/connectivity/connectivity.dart';
import 'package:yalla_go_app/core/connectivity/no_network_screen/no_network_screen.dart';
import 'package:yalla_go_app/core/language_settings/app_localization_setup.dart';
import 'package:yalla_go_app/core/notifications/push_notifications.dart';
import 'package:yalla_go_app/core/responsive_layout/ResponsiveArch/responsive_zoom.dart';
import 'package:yalla_go_app/core/routing/app_routes.dart';
import 'package:yalla_go_app/core/routing/configuration_route.dart';
import 'package:yalla_go_app/core/service/di/service_locator.dart';
import 'package:yalla_go_app/core/styles/theme/theme.dart';
import 'package:yalla_go_app/core/utils/app_env.dart';
import 'package:yalla_go_app/firebase_options.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_notifications/presentation/NotificationsBloc/bloc.dart';
import 'package:yalla_go_app/yalla_go/features/auth/data/data_source/google_auth_service.dart';
import 'package:yalla_go_app/yalla_go/features/customer/cart/domain/entities/cart_item_entity.dart';
import 'package:yalla_go_app/yalla_go/features/customer/cart/presentation/bloc/cart_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/customer/favourites/domain/entities/favourite_entity.dart';
import 'package:yalla_go_app/yalla_go/features/customer/favourites/presentation/bloc/favourites_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/customer/home/presentation/bloc/home_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/customer/home/presentation/bloc/home_event.dart';
import 'package:yalla_go_app/yalla_go/features/customer/profile/presentation/bloc/profile_bloc.dart';

class YallaGoApp extends StatelessWidget {
  const YallaGoApp({super.key});

  /// Centralized Initialization for all app services
  static Future<void> init() async {
    try {
      // 1. Environment Variables
      await EnvVariables.instance.init(envType: AppEnv.dev);

      // 2. Firebase & Hive
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      await Hive.initFlutter();
      Hive
        ..registerAdapter(FavouriteEntityAdapter())
        ..registerAdapter(CartItemEntityAdapter());
      await Hive.openBox<FavouriteEntity>('favourites');
      await Hive.openBox<CartItemEntity>('cart');
      await Hive.openBox<String>('hidden_notifications');
      await Hive.openBox<String>('pinned_notifications');
      await Hive.openBox<String>('unread_notifications');

      // 3. Service Locator (DI)
      await setUpInjection();

      // 4. Other core services
      debugPrint('--- Starting GoogleAuthService.init() ---');
      await GoogleAuthService().init();

      debugPrint('--- Starting ConnectivityController.init() ---');
      await ConnectivityController.instance.init();

      debugPrint('--- Starting PushNotifications.init() ---');
      await PushNotifications.init();

      debugPrint('--- YallaGoApp Init Core Services Completed ---');

      // 5. App configurations
      Bloc.observer = AppBlocObservers();

      SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(
          systemNavigationBarIconBrightness: Brightness.dark,
          statusBarIconBrightness: Brightness.dark,
        ),
      );

      // 6. Localization & Time Formatting
      timeago.setLocaleMessages('ar', timeago.ArMessages());
      timeago.setLocaleMessages('en', timeago.EnMessages());
      timeago.setLocaleMessages('ar_short', timeago.ArShortMessages());
      timeago.setLocaleMessages('en_short', timeago.EnShortMessages());
    } on Exception catch (e) {
      debugPrint('--- YallaGoApp Init Fatal Error: $e ---');
    }
  }

  @override
  Widget build(BuildContext context) {
    final navigatorKey = sl<GlobalKey<NavigatorState>>();

    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      child: ResponsiveZoomScope(
        referenceSize: const Size(375, 812),
        child: MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (context) => sl<ProfileBloc>(),
            ),
            BlocProvider(
              create: (context) => sl<FavouritesBloc>(),
            ),
            BlocProvider(
              create: (context) => sl<CartBloc>(),
            ),
            BlocProvider(
              create: (context) =>
                  sl<HomeBloc>()..add(const HomeEvent.fetchHomeData()),
            ),
            BlocProvider.value(value: sl<NotificationsBloc>()),
          ],
          child: BlocBuilder<AppCubit, AppState>(
            builder: (context, state) {
              final langCode = state.locale.languageCode;
              return MaterialApp(
                locale: state.locale,
                theme: themeLight(langCode),
                darkTheme: themeDark(langCode),
                themeMode: state.themeMode,
                supportedLocales: AppLocalizationSetup.supportedLocales,
                localizationsDelegates:
                    AppLocalizationSetup.localizationsDelegates,
                localeResolutionCallback:
                    AppLocalizationSetup.localeResolutionCallBack,
                onGenerateRoute: ConfigurationRoute.onGenerateRoute,
                initialRoute: AppRoutes.splash,
                navigatorKey: navigatorKey,
                debugShowCheckedModeBanner: false,
                builder: (context, widget) {
                  return ValueListenableBuilder<bool>(
                    valueListenable:
                        ConnectivityController.instance.isConnected,
                    builder: (_, isConnected, child) {
                      return GestureDetector(
                        onTap: FocusManager.instance.primaryFocus?.unfocus,
                        child: isConnected ? child! : const NoNetworkScreen(),
                      );
                    },
                    child: widget,
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
