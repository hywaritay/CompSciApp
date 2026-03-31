import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'models/models.dart';

class ApiClient {
  static const String baseUrl = 'https://compsciapi.onrender.com/api';

  static const String _tokenKey = 'auth_token';
  static const String _userKey = 'auth_user';

  static Future<Map<String, String>> _headers({
    bool includeAuth = true,
    String contentType = 'application/json',
  }) async {
    final headers = <String, String>{
      'Content-Type': contentType,
      'Accept': 'application/json',
    };

    if (includeAuth) {
      final token = await getToken();
      if (token != null) {
        headers['Authorization'] = 'Bearer $token';
      }
    }

    return headers;
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
  }

  static Future<void> saveUser(AuthResponse user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userKey, jsonEncode(user.toJson()));
  }

  static Future<AuthResponse?> getSavedUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString(_userKey);
    if (userJson != null) {
      return AuthResponse.fromJson(jsonDecode(userJson));
    }
    return null;
  }

  static Future<void> clearAuth() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
    await prefs.remove(_userKey);
  }

  static Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }

  static Future<ApiResponse<T>> get<T>(
    String endpoint, {
    bool includeAuth = true,
    Map<String, String>? queryParams,
    T Function(dynamic)? fromJsonT,
  }) async {
    try {
      final uri = Uri.parse(
        '$baseUrl$endpoint',
      ).replace(queryParameters: queryParams);

      final response = await http.get(
        uri,
        headers: await _headers(includeAuth: includeAuth),
      );

      return _handleResponse(response, fromJsonT);
    } catch (e) {
      return ApiResponse(
        success: false,
        message: 'Network error: ${e.toString()}',
        errors: [e.toString()],
      );
    }
  }

  static Future<ApiResponse<T>> post<T>(
    String endpoint, {
    dynamic body,
    bool includeAuth = true,
    T Function(dynamic)? fromJsonT,
  }) async {
    try {
      final uri = Uri.parse('$baseUrl$endpoint');
      final response = await http.post(
        uri,
        headers: await _headers(includeAuth: includeAuth),
        body: body != null ? jsonEncode(body) : null,
      );

      return _handleResponse(response, fromJsonT);
    } catch (e) {
      return ApiResponse(
        success: false,
        message: 'Network error: ${e.toString()}',
        errors: [e.toString()],
      );
    }
  }

  static Future<ApiResponse<T>> put<T>(
    String endpoint, {
    dynamic body,
    bool includeAuth = true,
    T Function(dynamic)? fromJsonT,
  }) async {
    try {
      final uri = Uri.parse('$baseUrl$endpoint');
      final response = await http.put(
        uri,
        headers: await _headers(includeAuth: includeAuth),
        body: body != null ? jsonEncode(body) : null,
      );

      return _handleResponse(response, fromJsonT);
    } catch (e) {
      return ApiResponse(
        success: false,
        message: 'Network error: ${e.toString()}',
        errors: [e.toString()],
      );
    }
  }

  static Future<ApiResponse<T>> delete<T>(
    String endpoint, {
    bool includeAuth = true,
    T Function(dynamic)? fromJsonT,
  }) async {
    try {
      final uri = Uri.parse('$baseUrl$endpoint');
      final response = await http.delete(
        uri,
        headers: await _headers(includeAuth: includeAuth),
      );

      return _handleResponse(response, fromJsonT);
    } catch (e) {
      return ApiResponse(
        success: false,
        message: 'Network error: ${e.toString()}',
        errors: [e.toString()],
      );
    }
  }

  static Future<ApiResponse<T>> uploadFile<T>(
    String endpoint, {
    required String filePath,
    required Map<String, String> fields,
    T Function(dynamic)? fromJsonT,
  }) async {
    try {
      final uri = Uri.parse('$baseUrl$endpoint');
      final request = http.MultipartRequest('POST', uri);

      final headers = await _headers(contentType: 'multipart/form-data');
      request.headers.addAll(headers);
      request.fields.addAll(fields);
      request.files.add(await http.MultipartFile.fromPath('file', filePath));

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      return _handleResponse(response, fromJsonT);
    } catch (e) {
      return ApiResponse(
        success: false,
        message: 'Network error: ${e.toString()}',
        errors: [e.toString()],
      );
    }
  }

  static Future<ApiResponse<T>> updateFile<T>(
    String endpoint, {
    String? filePath,
    required Map<String, String> fields,
    T Function(dynamic)? fromJsonT,
  }) async {
    try {
      final uri = Uri.parse('$baseUrl$endpoint');
      final request = http.MultipartRequest('PUT', uri);

      final headers = await _headers(contentType: 'multipart/form-data');
      request.headers.addAll(headers);
      request.fields.addAll(fields);

      if (filePath != null) {
        request.files.add(await http.MultipartFile.fromPath('file', filePath));
      }

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      return _handleResponse(response, fromJsonT);
    } catch (e) {
      return ApiResponse(
        success: false,
        message: 'Network error: ${e.toString()}',
        errors: [e.toString()],
      );
    }
  }

  static Future<List<int>> downloadFile(String endpoint) async {
    final uri = Uri.parse('$baseUrl$endpoint');
    final response = await http.get(uri, headers: await _headers());

    if (response.statusCode == 200) {
      return response.bodyBytes;
    } else {
      throw Exception('Failed to download file: ${response.statusCode}');
    }
  }

  static ApiResponse<T> _handleResponse<T>(
    http.Response response,
    T Function(dynamic)? fromJsonT,
  ) {
    try {
      final json = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return ApiResponse.fromJson(json, fromJsonT);
      } else {
        return ApiResponse(
          success: false,
          message: json['message'] as String? ?? 'Request failed',
          errors: json['errors'] != null
              ? List<String>.from(json['errors'])
              : ['HTTP ${response.statusCode}'],
        );
      }
    } catch (e) {
      return ApiResponse(
        success: false,
        message: 'Failed to parse response',
        errors: [e.toString()],
      );
    }
  }
}
