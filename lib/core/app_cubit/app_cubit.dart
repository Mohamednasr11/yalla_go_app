import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/core/service/shared_pref/shared_pref.dart';


part 'app_state.dart';

part 'app_cubit.freezed.dart';

// app_cubit.dart
class AppCubit extends Cubit<AppState> {
  AppCubit(this._prefs) : super(const AppState());
  final SharedPref _prefs;

  static const _themeKey = 'app_theme_pref';

  void init() {
    final langCode = _prefs.getString(AppKeys.language) ?? 'en';
    final themeModeIndex = _prefs.getInt(_themeKey) ?? ThemeMode.system.index;

    emit(
      AppState.fromPrefs(
        langCode: langCode,
        themeModeIndex: themeModeIndex,
      ),
    );
  }


  Future<void> changeLang(String langCode) async {
    await _prefs.setString(AppKeys.language,langCode);
    emit(state.copyWith(locale: Locale(langCode)));
  }

  void toArabic() => changeLang('ar');

  void toEnglish() => changeLang('en');

  Future<void> setTheme(ThemeMode themeMode) async {
    await _prefs.setInt(_themeKey, themeMode.index);
    emit(state.copyWith(themeMode: themeMode));
  }

  Future<void> toggleTheme() async {
    final newTheme = state.themeMode == ThemeMode.dark
        ? ThemeMode.light
        : ThemeMode.dark;
    await setTheme(newTheme);
  }
}
