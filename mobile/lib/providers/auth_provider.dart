import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fnvisor_app/services/api_service.dart';

const _keyToken = 'auth_token';

class AuthProvider extends ChangeNotifier {
  AuthProvider({ApiService? api}) : _api = api ?? ApiService();

  final ApiService _api;
  String? _token;

  String? get token => _token;
  bool get isLoggedIn => _token != null && _token!.isNotEmpty;

  Future<void> loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString(_keyToken);
    _api.token = _token;
    notifyListeners();
  }

  Future<void> _saveToken(String t) async {
    _token = t;
    _api.token = t;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyToken, t);
    notifyListeners();
  }

  Future<void> clearToken() async {
    _token = null;
    _api.token = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyToken);
    notifyListeners();
  }

  Future<String?> login(String email, String password) async {
    final result = await _api.login(email, password);
    if (result != null) {
      await _saveToken(result);
      return null;
    }
    return _api.lastAuthError;
  }

  Future<String?> register(String email, String password, {String? name}) async {
    final result = await _api.register(email, password, name: name);
    if (result != null) {
      await _saveToken(result);
      return null;
    }
    return _api.lastAuthError;
  }

  Future<String?> loginWithGoogle(String idToken) async {
    final result = await _api.loginWithGoogle(idToken);
    if (result != null) {
      await _saveToken(result);
      return null;
    }
    return _api.lastAuthError;
  }

  Future<void> logout() async {
    await clearToken();
  }
}
