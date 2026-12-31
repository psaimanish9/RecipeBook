import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:recipebook/features/auth/provider/auth_notifier.dart';
import 'package:recipebook/features/home/provider/recipe_notifier.dart';

class RecipeScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authRepo = ref.read(authNotifierProvider.notifier);
    final recipes = ref.watch(recipeNotifierProvider);
    final imageCacheWidth = (120 * MediaQuery.devicePixelRatioOf(context))
        .round();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Recipes"),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: IconButton(
              onPressed: () => authRepo.logout(),
              icon: Icon(Icons.logout),
            ),
          ),
        ],
      ),
      body: recipes.when(
        error: (error, stackTrace) {
          return Text("Error: $error");
        },
        loading: () => Center(child: const CircularProgressIndicator()),
        data: (data) {
          final items = data?.recipes ?? [];

          return ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, index) {
              final recipe = items[index];

              return ListTile(
                title: Text(recipe.name),
                contentPadding: EdgeInsets.all(16),
                leading: Image.network(
                  recipe.image,
                  width: 120,
                  height: 300,
                  cacheWidth: imageCacheWidth,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => const SizedBox(
                    width: 120,
                    height: 56,
                    child: Icon(Icons.broken_image),
                  ),
                ),

                subtitle: Text(
                  "${recipe.difficulty} | ${recipe.cookTimeMinutes} mins | ${recipe.servings} serving",
                ),

                onTap: () {
                  if (kDebugMode) {
                    debugPrint("Selected recipe: ${recipe.id}");
                  }
                },
              );
            },
          );
        },
      ),
    );
  }
}
