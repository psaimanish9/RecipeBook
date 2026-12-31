import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:recipebook/core/storage/secure_storage.dart';
import 'package:recipebook/features/auth/provider/auth_notifier.dart';
import 'package:recipebook/features/auth/views/login_screen.dart';
import 'package:recipebook/features/home/views/recipe_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final secureStorageRepo = ref.watch(secureStorageProvider);
  final user = ref.watch(authNotifierProvider);

  final refreshNotifier = ValueNotifier<int>(0);

  ref.listen(authNotifierProvider, (_, _) {
    refreshNotifier.value++;
  });

  final router = GoRouter(
    initialLocation: "/home",
    refreshListenable: refreshNotifier,
    redirect: (context, state) {
      final authState = ref.read(authNotifierProvider);
      if (authState.isLoading) return null;

      final onLoginScreen = state.matchedLocation == "/login";
      final isLoggedIn = authState.value != null;

      if (!isLoggedIn && !onLoginScreen) return "/login";
      if (isLoggedIn && onLoginScreen) return "/home";

      return null;
    },
    routes: [
      GoRoute(path: "/login", builder: (context, state) => const LoginScreen()),

      GoRoute(path: "/home", builder: (context, state) => const RecipeScreen()),
    ],
  );

  ref.onDispose(() {
    refreshNotifier.dispose();
    router.dispose();
  });

  return router;
});
