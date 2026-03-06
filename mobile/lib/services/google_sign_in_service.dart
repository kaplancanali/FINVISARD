import 'package:google_sign_in/google_sign_in.dart';

/// Returns Google ID token for backend verification, or null on cancel/failure.
class GoogleSignInService {
  static final _googleSignIn = GoogleSignIn(
    scopes: ['email'],
  );

  Future<String?> signInAndGetIdToken() async {
    try {
      final account = await _googleSignIn.signIn();
      if (account == null) return null;
      final auth = await account.authentication;
      return auth.idToken;
    } catch (_) {
      return null;
    }
  }
}
