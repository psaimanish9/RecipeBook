import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

final secureStorageProvider = Provider<SecureStorage>((ref) {
  return SecureStorage(const FlutterSecureStorage());
});

class SecureStorage {
  final FlutterSecureStorage _storage;
  SecureStorage(this._storage);

  static const String _accessToken = "accessToken";
  static const String _refreshToken = "refreshToken";

  Future<String?> get getAccessToken async => _storage.read(key: _accessToken);

  Future<String?> get getRefreshToken async =>
      _storage.read(key: _refreshToken);

  Future<bool> hasToken() async {
    return await getAccessToken != null;
  }

  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    await _storage.write(key: _accessToken, value: accessToken);
    await _storage.write(key: _refreshToken, value: refreshToken);
  }

  Future<void> deleteTokens() async {
    await _storage.delete(key: _accessToken);
    await _storage.delete(key: _refreshToken);
  }
}
