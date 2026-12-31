import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:recipebook/core/network/api_client.dart';
import 'package:recipebook/features/home/models/recipes.dart';

final recipeRepositoryProvider = Provider((ref) {
  return RecipesRepository(ref.watch(apiClientProvider));
});

class RecipesRepository {
  final Dio _dio;

  RecipesRepository(this._dio);

  Future<Recipes> fetchRecipes() async {
    final res = await _dio.get("/recipes");
    final data = res.data as Map<String, dynamic>;

    return Recipes.fromJson(data);
  }
}
