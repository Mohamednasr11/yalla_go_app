import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:yalla_go_app/core/service/shared_pref/prefs_keys.dart';
import 'package:yalla_go_app/core/service/shared_pref/shared_pref.dart';
import 'package:yalla_go_app/core/utils/app_logout.dart';

class DioFactory {
  DioFactory._();

  static Dio? dio;

  static Dio getDio() {
    const timeOut = Duration(seconds: 60);

    if (dio == null) {
      dio = Dio();
      dio!
        ..options.connectTimeout = timeOut
        ..options.receiveTimeout = timeOut;

      addDioInterceptor();
      return dio!;
    }
    return dio!;
  }

  static void addDioInterceptor() {
    dio?.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        request: false,
        compact: false,
      ),
    );

    dio?.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final token = SharedPref().getString(PrefKeys.accessToken);
          if (token != null &&
              token.isNotEmpty &&
              token != 'google_mock_token') {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
        onError: (error, handler) async {
          if (error.response?.statusCode == 401 ||
              error.response?.statusCode == 403) {
            await AppLogout().logout();
          }
          return handler.next(error);
        },
      ),
    );
  }
}
