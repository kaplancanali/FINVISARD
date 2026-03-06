import 'dart:convert';
import 'package:http/http.dart' as http;

/// API client. Auth endpoints: POST /auth/register, /auth/login, /auth/google.
class ApiService {
  ApiService({this.baseUrl = 'http://localhost:8000'});
  final String baseUrl;

  String? _token;
  String? lastAuthError;

  set token(String? value) => _token = value;

  Map<String, String> get _headers => {
        'Content-Type': 'application/json',
        if (_token != null) 'Authorization': 'Bearer $_token',
      };

  Future<Map<String, dynamic>?> getHealth() async {
    try {
      final r = await http.get(Uri.parse('$baseUrl/health'), headers: _headers).timeout(const Duration(seconds: 5));
      if (r.statusCode == 200) return jsonDecode(r.body) as Map<String, dynamic>?;
    } catch (_) {}
    return null;
  }

  /// POST /auth/register -> { access_token }
  Future<String?> register(String email, String password, {String? name}) async {
    lastAuthError = null;
    try {
      final body = jsonEncode({'email': email, 'password': password});
      final r = await http
          .post(Uri.parse('$baseUrl/auth/register'), headers: {'Content-Type': 'application/json'}, body: body)
          .timeout(const Duration(seconds: 15));
      final data = jsonDecode(r.body);
      if (r.statusCode == 200 && data is Map && data['access_token'] != null) {
        return data['access_token'] as String;
      }
      if (r.statusCode == 400 && data is Map && data['detail'] != null) {
        lastAuthError = data['detail'] is String ? data['detail'] : data['detail'].toString();
      }
    } catch (e) {
      final msg = e.toString();
      lastAuthError = (msg.contains('Failed to fetch') || msg.contains('ClientException') || msg.contains('Connection'))
          ? 'CONNECTION_ERROR'
          : msg;
    }
    return null;
  }

  /// POST /auth/login -> { access_token }
  Future<String?> login(String email, String password) async {
    lastAuthError = null;
    try {
      final body = jsonEncode({'email': email, 'password': password});
      final r = await http
          .post(Uri.parse('$baseUrl/auth/login'), headers: {'Content-Type': 'application/json'}, body: body)
          .timeout(const Duration(seconds: 15));
      final data = jsonDecode(r.body);
      if (r.statusCode == 200 && data is Map && data['access_token'] != null) {
        return data['access_token'] as String;
      }
      if (r.statusCode == 401 && data is Map && data['detail'] != null) {
        lastAuthError = data['detail'] is String ? data['detail'] : data['detail'].toString();
      }
    } catch (e) {
      final msg = e.toString();
      lastAuthError = (msg.contains('Failed to fetch') || msg.contains('ClientException') || msg.contains('Connection'))
          ? 'CONNECTION_ERROR'
          : msg;
    }
    return null;
  }

  /// POST /auth/google { id_token } -> { access_token }
  Future<String?> loginWithGoogle(String idToken) async {
    lastAuthError = null;
    try {
      final body = jsonEncode({'id_token': idToken});
      final r = await http
          .post(Uri.parse('$baseUrl/auth/google'), headers: {'Content-Type': 'application/json'}, body: body)
          .timeout(const Duration(seconds: 15));
      final data = jsonDecode(r.body);
      if (r.statusCode == 200 && data is Map && data['access_token'] != null) {
        return data['access_token'] as String;
      }
      if (r.statusCode == 401 && data is Map && data['detail'] != null) {
        lastAuthError = data['detail'] is String ? data['detail'] : data['detail'].toString();
      }
    } catch (e) {
      final msg = e.toString();
      lastAuthError = (msg.contains('Failed to fetch') || msg.contains('ClientException') || msg.contains('Connection'))
          ? 'CONNECTION_ERROR'
          : msg;
    }
    return null;
  }

  /// Placeholder: fetch speculation score (authenticated when backend ready).
  Future<Map<String, dynamic>?> getSpeculationScore(String symbol) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return {
      'symbol': symbol,
      'score': 42,
      'level': 'medium',
      'contributors': [
        {'name': 'Volume spike', 'contribution': 15},
        {'name': 'News sentiment', 'contribution': 12},
        {'name': 'Price anomaly', 'contribution': 15},
      ],
    };
  }
}
