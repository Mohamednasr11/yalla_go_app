import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

class GoogleAuthService {
  factory GoogleAuthService() => _instance;

  GoogleAuthService._internal();

  static final GoogleAuthService _instance = GoogleAuthService._internal();

  late final GoogleSignIn _googleSignIn;
  final String clientId =
      '932378782781-m14kpqkah8c13efmbbd5sctg1t7euo13.apps'
      '.googleusercontent.com';
  final String serverClientId =
      '932378782781-1sk8jj7g57dvpam7mo6f9mqga9mfkvi4'
      '.apps.googleusercontent.com';

  Future<void> init() async {
    _googleSignIn = GoogleSignIn(
      clientId: clientId,
      serverClientId: serverClientId,
      scopes: ['email', 'profile'],
    );
    debugPrint('--- GoogleAuthService initialized (Mobile Only) ---');
  }

  /// Returns [GoogleSignInAccount] (Mobile).
  Future<GoogleSignInAccount?> authenticate() async {
    return _authenticateMobile();
  }

  Future<GoogleSignInAccount?> _authenticateMobile() async {
    try {
      await _googleSignIn.signOut();

      final googleUser = await _googleSignIn.signIn();
      return googleUser;
    } on Exception catch (e) {
      debugPrint('--- Native Google Auth Error: $e ---');
      return null;
    }
  }

  Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
    } on Exception catch (e) {
      debugPrint('--- Google SignOut Error: $e ---');
    }
  }
}
