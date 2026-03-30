import '../api_client.dart';
import '../models/models.dart';

class AuthService {
  static Future<ApiResponse<AuthResponse>> login(
    String email,
    String password,
  ) async {
    final response = await ApiClient.post<AuthResponse>(
      '/Auth/login',
      body: LoginRequest(email: email, password: password).toJson(),
      includeAuth: false,
      fromJsonT: (json) => AuthResponse.fromJson(json),
    );

    if (response.success && response.data != null) {
      await ApiClient.saveToken(response.data!.token);
      await ApiClient.saveUser(response.data!);
    }

    return response;
  }

  static Future<ApiResponse<AuthResponse>> register(
    String username,
    String email,
    String password, {
    int role = 2,
  }) async {
    final response = await ApiClient.post<AuthResponse>(
      '/Auth/register',
      body: RegisterRequest(
        username: username,
        email: email,
        password: password,
        role: role,
      ).toJson(),
      includeAuth: false,
      fromJsonT: (json) => AuthResponse.fromJson(json),
    );

    if (response.success && response.data != null) {
      await ApiClient.saveToken(response.data!.token);
      await ApiClient.saveUser(response.data!);
    }

    return response;
  }

  static Future<void> logout() async {
    await ApiClient.clearAuth();
  }

  static Future<bool> isLoggedIn() async {
    return ApiClient.isLoggedIn();
  }

  static Future<AuthResponse?> getCurrentUser() async {
    return ApiClient.getSavedUser();
  }

  static Future<ApiResponse<UserResponse>> getUserById(String id) async {
    return ApiClient.get<UserResponse>(
      '/Auth/users/$id',
      fromJsonT: (json) => UserResponse.fromJson(json),
    );
  }

  static Future<ApiResponse<List<UserResponse>>> getAllUsers() async {
    return ApiClient.get<List<UserResponse>>(
      '/Auth/users',
      fromJsonT: (json) =>
          (json as List).map((e) => UserResponse.fromJson(e)).toList(),
    );
  }
}
