import 'package:dio/dio.dart';
import 'package:recipebook/features/auth/models/login_request.dart';
import 'package:recipebook/features/auth/models/login_response.dart';

class AuthRepository {
  final Dio _dio = Dio();

  Future<LoginResponse> login(LoginRequest request) async {
    final response = await _dio.post(
      "https://dummyjson.com/auth/login",
      data: {
        "username": request.username,
        "password": request.password,
        "expireInMins": request.expiresInMins ?? 1,
      },
    );

    final data = response.data as Map<String, dynamic>;
    return LoginResponse.fromJson(data);
  }
}
