import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:recipebook/features/home/provider/recipe_notifier.dart';

class RecipeScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recipes = ref.watch(recipeNotifierProvider);
    final recipeNotifier = ref.read(recipeNotifierProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text("Recipes")),
      body: recipes.when(
        error: (error, stackTrace) {
          return Text("Error: $error");
        },
        loading: () => Center(child: const CircularProgressIndicator()),
        data: (data) => ListView.builder(
          itemCount: data?.recipes.length,
          itemBuilder: (context, index) {
            final recipe = data?.recipes[index];

            return ListTile(
              title: Text(recipe!.name),
              contentPadding: EdgeInsets.all(16),
              leading: Image.network(
                recipe.image,
                height: 300,
                width: 120,
                fit: BoxFit.cover,
              ),

              subtitle: Text(
                "${recipe.difficulty} | ${recipe.cookTimeMinutes} mins | ${recipe.servings} serving",
              ),

              onTap: () {
                print(recipe.id);
              },
            );
          },
        ),
      ),
    );
  }
}
