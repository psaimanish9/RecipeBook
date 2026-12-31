import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:recipebook/core/storage/secure_storage.dart';
import 'package:recipebook/features/auth/models/user.dart';
import 'package:recipebook/features/auth/models/login_request.dart';
import 'package:recipebook/features/auth/repositories/auth_repository.dart';

final authNotifierProvider = AsyncNotifierProvider<AuthNotifier, User?>(
  AuthNotifier.new,
);

class AuthNotifier extends AsyncNotifier<User?> {
  @override
  FutureOr<User?> build() async {
    final secureStorage = ref.watch(secureStorageProvider);
    final authRepo = ref.watch(authRepositoryProvider);

    if (await secureStorage.hasToken()) {
      try {
        return await authRepo.getMe();
      } catch (_) {
        await secureStorage.deleteTokens();
        return null;
      }
    }

    return null;
  }

  Future<void> login(LoginRequest request) async {
    final authRepo = ref.read(authRepositoryProvider);

    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      await authRepo.login(request);
      return authRepo.getMe();
    });
  }

  Future<void> logout() async {
    final authRepo = ref.read(authRepositoryProvider);

    await authRepo.logout();
    state = const AsyncData(null);
  }
}
