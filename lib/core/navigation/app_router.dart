import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:recipebook/features/auth/provider/auth_notifier.dart';
import 'package:recipebook/features/auth/views/login_screen.dart';
import 'package:recipebook/features/home/views/recipe_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: "/login",
    redirect: (context, state) {
      final currentRouter = state.matchedLocation;
      final onLoginScreen = currentRouter == "/login";

      final user = ref.watch(authNotifierProvider);

      if (!onLoginScreen && user.value == null) return "/login";

      if (user.value != null && onLoginScreen) return "/home";
    },
    routes: [
      GoRoute(path: "/login", builder: (context, state) => const LoginScreen()),

      GoRoute(path: "/home", builder: (context, state) => const RecipeScreen()),
    ],
    
  );

  return router;
});
