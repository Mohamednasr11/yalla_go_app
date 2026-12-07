import 'package:flutter_dotenv/flutter_dotenv.dart';

enum AppEnv { dev }

class EnvVariables {
  EnvVariables._();

  static final EnvVariables instance = EnvVariables._();
  String _envType = '';
  String _notificationBaseUrl = '';
  String _firebaseKey = '';
  String _appwriteEndpoint = '';
  String _appwriteProjectId = '';

  Future<void> init({required AppEnv envType}) async {
    switch (envType) {
      case AppEnv.dev:
        await dotenv.load(fileName: '.env.dev');
    }
    _envType = dotenv.get('ENV_TYPE');
    _notificationBaseUrl=dotenv.get('NOTIFICATION_BASE_URL');
    _firebaseKey=dotenv.get('FIREBASE_KEY');
    _appwriteEndpoint = dotenv.get('APPWRITE_ENDPOINT');
    _appwriteProjectId = dotenv.get('APPWRITE_PROJECT_ID');

  }

  bool get debugMode => _envType == 'dev';
  String get notificationBaseUrl => _notificationBaseUrl;
  String get firebaseKey => _firebaseKey;
  String get appwriteEndpoint => _appwriteEndpoint;
  String get appwriteProjectId => _appwriteProjectId;
}
