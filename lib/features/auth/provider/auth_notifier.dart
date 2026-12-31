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
    final authRepo = ref.watch(authRepositoryProvider);
    final data = await authRepo.getMe();

    if (data.toJson().isNotEmpty) {
      return data;
    }

    return null;
  }

  Future<void> login(LoginRequest request) async {
    final authRepo = ref.watch(authRepositoryProvider);
    final secureStorageRepo = ref.watch(secureStorageProvider);

    state = const AsyncLoading();

    state = await AsyncValue.guard(() {
      authRepo.login(request);

      return authRepo.getMe();
    });
  }

  Future<void> logout() async {
    state = const AsyncData(null);
  }
}
