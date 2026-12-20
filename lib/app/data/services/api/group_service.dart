import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../models/group.dart';
import 'api_service.dart';

class GroupService {
  GroupService({ApiService? apiService})
    : _apiService = apiService ?? ApiService();

  final ApiService _apiService;

  /// Fetches the list of groups for the authenticated user.
  Future<List<Group>> fetchGroups() async {
    final response = await _apiService.get('/api/groups');

    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (response.body.isEmpty) return [];
      final data = jsonDecode(response.body);
      if (data is List) {
        return data
            .map((json) => Group.fromJson(json as Map<String, dynamic>))
            .toList();
      }
      return [];
    }

    throw Exception(_extractErrorMessage(response, 'Failed to fetch groups'));
  }

  /// Creates a new group.
  Future<Group> createGroup({required String name, String? description}) async {
    final response = await _apiService.post(
      '/api/groups',
      body: {
        'name': name.trim(),
        if (description != null && description.trim().isNotEmpty)
          'description': description.trim(),
      },
    );

    if (response.statusCode >= 200 && response.statusCode < 300) {
      final data = jsonDecode(response.body);
      if (data is Map<String, dynamic>) {
        return Group.fromJson(data);
      }
      throw Exception('Invalid server response format');
    }

    throw Exception(_extractErrorMessage(response, 'Failed to create group'));
  }

  String _extractErrorMessage(http.Response response, String fallbackLabel) {
    String message = '$fallbackLabel (${response.statusCode})';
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
        // Keep fallback message if body is not valid JSON
      }
    }
    return message;
  }
}
