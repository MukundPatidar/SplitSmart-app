
import 'dart:convert';
import 'package:http/http.dart' as http;

import '../storage/secure_storage_service.dart';

class ApiService {
  static const String baseUrl = 'http://192.168.1.68:8080';

  final SecureStorageService _storage = SecureStorageService();

  Future<Map<String, String>> _getHeaders() async {
    final token = await _storage.getToken();

    return {
      'Content-Type': 'application/json',
      if (token != null)
        'Authorization': 'Bearer $token',
    };
  }

  Future<http.Response> get(String endpoint) async {
    final url = Uri.parse('$baseUrl$endpoint');

    return await http.get(
      url,
      headers: await _getHeaders(),
    );
  }

  Future<http.Response> post(
      String endpoint, {
        required Map<String, dynamic> body,
      }) async {
    final url = Uri.parse('$baseUrl$endpoint');

    return await http.post(
      url,
      headers: await _getHeaders(),
      body: jsonEncode(body),
    );
  }
}
