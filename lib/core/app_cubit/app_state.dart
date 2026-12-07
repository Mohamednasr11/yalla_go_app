part of 'app_cubit.dart';

@freezed
abstract class AppState with _$AppState {
  const factory AppState({
    @Default(ThemeMode.system) ThemeMode themeMode,
    @Default(Locale('en')) Locale locale,
    @Default(false) bool isLoading,
  }) = _AppState;

  // 1. Add this empty private constructor
  const AppState._();

  factory AppState.fromPrefs({
    required String langCode,
    required int themeModeIndex,
  }) => AppState(
    locale: Locale(langCode),
    themeMode: ThemeMode.values[themeModeIndex],
  );
}
