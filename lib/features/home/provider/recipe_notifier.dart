import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:recipebook/features/home/models/recipes.dart';
import 'package:recipebook/features/home/repository/recipes_repository.dart';

final recipeNotifierProvider = AsyncNotifierProvider<RecipeNotifier, Recipes?>(
  RecipeNotifier.new,
);

class RecipeNotifier extends AsyncNotifier<Recipes?> {
  @override
  FutureOr<Recipes?> build() async {
    final recipesAuth = ref.watch(recipeRepositoryProvider);

    final recipes = await recipesAuth.fetchRecipes();

    if (recipes.toJson().isNotEmpty) {
      return recipes;
    }

    return null;
  }
}
