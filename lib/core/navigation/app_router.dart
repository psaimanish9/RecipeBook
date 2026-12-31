import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:recipebook/features/auth/provider/auth_notifier.dart';
import 'package:recipebook/features/auth/views/login_screen.dart';
import 'package:recipebook/features/home/models/recipes.dart';
import 'package:recipebook/features/home/views/recipe_info_screen.dart';
import 'package:recipebook/features/home/views/recipe_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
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
      GoRoute(
        path: "/recipe/:id",
        name: "recipeInfo",
        builder: (context, state) {
          final id = state.pathParameters['id'] as String;

          final recipe = state.extra is Recipe ? state.extra as Recipe : null;

          if (kDebugMode) print(recipe!.name);

          return RecipeInfoScreen(id: id, recipe: recipe);
        },
      ),
    ],
  );

  ref.onDispose(() {
    refreshNotifier.dispose();
    router.dispose();
  });

  return router;
});
