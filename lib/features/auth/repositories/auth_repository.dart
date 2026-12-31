import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:recipebook/core/network/api_client.dart';
import 'package:recipebook/features/auth/models/login_request.dart';
import 'package:recipebook/features/auth/models/login_response.dart';
import 'package:recipebook/features/auth/models/user.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(ref.watch(apiClientProvider));
});

class AuthRepository {
  final Dio _dio;

  AuthRepository(this._dio);

  Future<LoginResponse> login(LoginRequest request) async {
    final response = await _dio.post(
      "/auth/login",
      data: {
        "username": request.username,
        "password": request.password,
        "expireInMins": request.expiresInMins ?? 1,
      },
    );

    final data = response.data as Map<String, dynamic>;
    return LoginResponse.fromJson(data);
  }

  Future<User> getMe() async {
    final res = await _dio.get(
      "/auth/me",
      options: Options(
        headers: {
          'Authorization': 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MSwidXNlcm5hbWUiOiJlbWlseXMiLCJlbWFpbCI6ImVtaWx5LmpvaG5zb25AeC5kdW1teWpzb24uY29tIiwiZmlyc3ROYW1lIjoiRW1pbHkiLCJsYXN0TmFtZSI6IkpvaG5zb24iLCJnZW5kZXIiOiJmZW1hbGUiLCJpbWFnZSI6Imh0dHBzOi8vZHVtbXlqc29uLmNvbS9pY29uL2VtaWx5cy8xMjgiLCJpYXQiOjE3OTg3MTQ3MjMsImV4cCI6MTc5ODcxODMyM30.FGXfa4jQqR6UqUpDHp0waFYcCYZMSI2JXK5DczXqM6o',
        },
      ),
    );

    final data = res.data as Map<String, dynamic>;
    return User.fromJson(data);
  }
}
