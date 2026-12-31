import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:recipebook/core/network/api_client.dart';
import 'package:recipebook/core/storage/secure_storage.dart';
import 'package:recipebook/features/auth/models/login_request.dart';
import 'package:recipebook/features/auth/models/login_response.dart';
import 'package:recipebook/features/auth/models/user.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(
    ref.watch(apiClientProvider),
    ref.watch(secureStorageProvider),
  );
});

class AuthRepository {
  final Dio _dio;
  final SecureStorage _storage;

  AuthRepository(this._dio, this._storage);

  Future<LoginResponse> login(LoginRequest request) async {
    final response = await _dio.post(
      "/auth/login",
      data: {
        "username": request.username,
        "password": request.password,
        "expiresInMins": request.expiresInMins ?? 1,
      },
    );

    final data = response.data as Map<String, dynamic>;

    await _storage.saveTokens(
      accessToken: data["accessToken"] as String,
      refreshToken: data["refreshToken"] as String,
    );

    return LoginResponse.fromJson(data);
  }

  Future<User> getMe() async {
    final token = await _storage.getAccessToken;

    final res = await _dio.get(
      "/auth/me",
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );

    final data = res.data as Map<String, dynamic>;
    return User.fromJson(data);
  }

  Future<void> logout() async {
    await _storage.deleteTokens();
  }
}
