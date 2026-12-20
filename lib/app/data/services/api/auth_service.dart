import 'dart:convert';
import 'package:http/http.dart' as http;

import '../storage/secure_storage_service.dart';
import 'api_service.dart';

class AuthService {
  AuthService({
    ApiService? apiService,
    SecureStorageService? storage,
  })  : _apiService = apiService ?? ApiService(),
        _storage = storage ?? SecureStorageService();

  final ApiService _apiService;
  final SecureStorageService _storage;

  Future<bool> isLoggedIn() async {
    try {
      final token = await _storage.getToken();
      return token != null && token.trim().isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  Future<void> logout() async {
    await _storage.deleteToken();
  }

  Future<void> login({
    required String mobileNo,
    required String password,
  }) async {
    final response = await _apiService.post(
      '/api/auth/login',
      body: {
        'mobileNo': mobileNo,
        'password': password,
      },
    );

    await _handleAuthResponse(
      response,
      successCodes: const {200},
      failureLabel: 'Login failed',
    );
  }

  Future<void> signup({
    required String name,
    required String mobileNo,
    required String password,
  }) async {
    final response = await _apiService.post(
      '/api/auth/signup',
      body: {
        'name': name,
        'mobileNo': mobileNo,
        'password': password,
      },
    );

    await _handleAuthResponse(
      response,
      successCodes: const {200, 201},
      failureLabel: 'Signup failed',
    );
  }

  Future<void> _handleAuthResponse(
    http.Response response, {
    required Set<int> successCodes,
    required String failureLabel,
  }) async {
    if (successCodes.contains(response.statusCode)) {
      if (response.body.isNotEmpty) {
        final data = jsonDecode(response.body);
        if (data is Map<String, dynamic>) {
          final accessToken = data['accessToken'];
          if (accessToken is String && accessToken.isNotEmpty) {
            await _storage.saveToken(accessToken);
          }
        }
      }
      return;
    }

    String message = '$failureLabel (${response.statusCode})';
    if (response.body.isNotEmpty) {
      try {
        final data = jsonDecode(response.body);
        if (data is Map<String, dynamic>) {
          final serverMessage = data['message'] ?? data['error'];
          if (serverMessage is String && serverMessage.isNotEmpty) {
            message = serverMessage;
          }
        }
      } catch (_) {
        // Ignore non-JSON error body and keep fallback status message.
      }
    }
    throw Exception(message);
  }
}
