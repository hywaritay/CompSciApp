class AuthResponse {
  final String id;
  final String username;
  final String email;
  final String role;
  final String token;
  final DateTime tokenExpiration;

  AuthResponse({
    required this.id,
    required this.username,
    required this.email,
    required this.role,
    required this.token,
    required this.tokenExpiration,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      id: json['id'] as String,
      username: json['username'] as String,
      email: json['email'] as String,
      role: json['role'] as String,
      token: json['token'] as String,
      tokenExpiration: DateTime.parse(json['tokenExpiration'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'role': role,
      'token': token,
      'tokenExpiration': tokenExpiration.toIso8601String(),
    };
  }
}

class LoginRequest {
  final String email;
  final String password;

  LoginRequest({required this.email, required this.password});

  Map<String, dynamic> toJson() {
    return {'email': email, 'password': password};
  }
}

class RegisterRequest {
  final String username;
  final String email;
  final String password;
  final int role;

  RegisterRequest({
    required this.username,
    required this.email,
    required this.password,
    this.role = 2,
  });

  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'email': email,
      'password': password,
      'role': role,
    };
  }
}

class UserResponse {
  final String id;
  final String username;
  final String email;
  final String role;
  final DateTime createdAt;

  UserResponse({
    required this.id,
    required this.username,
    required this.email,
    required this.role,
    required this.createdAt,
  });

  factory UserResponse.fromJson(Map<String, dynamic> json) {
    return UserResponse(
      id: json['id'] as String,
      username: json['username'] as String,
      email: json['email'] as String,
      role: json['role'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}
