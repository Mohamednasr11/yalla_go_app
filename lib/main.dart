import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yalla_go_app/core/app_cubit/app_cubit.dart';
import 'package:yalla_go_app/core/service/di/service_locator.dart';
import 'package:yalla_go_app/yalla_go_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize all app services (Firebase, DI, Env, etc.)
  await YallaGoApp.init();

  runApp(
    ProviderScope(
      child: BlocProvider(
        create: (context) => sl<AppCubit>()..init(),
        child: const YallaGoApp(),
      ),
    ),
  );
}
