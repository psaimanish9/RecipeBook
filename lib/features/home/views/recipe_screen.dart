import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:recipebook/features/auth/provider/auth_notifier.dart';
import 'package:recipebook/features/home/models/recipes.dart';
import 'package:recipebook/features/home/provider/recipe_notifier.dart';

class RecipeScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<RecipeScreen> createState() => _RecipeScreenState();
}

class _RecipeScreenState extends ConsumerState<RecipeScreen> {
  bool isGridView = false;

  @override
  Widget build(BuildContext context) {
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
            child: Row(
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      isGridView = !isGridView;
                    });
                  },
                  icon: Icon(isGridView ? Icons.grid_view : Icons.view_list),
                ),

                IconButton(
                  onPressed: () => authRepo.logout(),
                  icon: Icon(Icons.logout),
                ),
              ],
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

          return RenderRecipes(
            items: items,
            isGrid: isGridView,
            imageCacheWidth: imageCacheWidth,
          );
        },
      ),
    );
  }
}

class RenderRecipes extends StatelessWidget {
  const new({
    super.key,
    required this.items,
    required this.imageCacheWidth,
    this.isGrid = false,
  });

  final List<Recipe> items;
  final int imageCacheWidth;
  final bool isGrid;

  void onTapRecipe(BuildContext ctx, Recipe recipe) {
    ctx.pushNamed(
      "recipeInfo",
      pathParameters: {"id": recipe.id.toString()},
      extra: recipe,
    );
  }

  @override
  Widget build(BuildContext context) {
    return isGrid
        ? GridView.builder(
            itemCount: items.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
            ),
            itemBuilder: (context, index) {
              final recipe = items[index];

              return Card(
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () {
                    if (kDebugMode) {
                      print(recipe.id);
                    }

                    onTapRecipe(context, recipe);
                  },
                  child: Column(
                    spacing: 4,
                    children: [
                      Image.network(
                        recipe.image,
                        width: 120,
                        height: 120,
                        fit: BoxFit.cover,
                        cacheWidth: imageCacheWidth,
                        errorBuilder: (_, _, _) => const SizedBox(
                          width: 120,
                          height: 56,
                          child: Icon(Icons.broken_image),
                        ),
                      ),

                      Text(
                        recipe.name,
                        maxLines: 1,
                        style: TextStyle(fontWeight: FontWeight.w900),
                      ),

                      Text(
                        "${recipe.difficulty} | ${recipe.prepTimeMinutes} mins | ${recipe.servings} serving",
                        style: TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
              );
            },
          )
        : ListView.builder(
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

                    onTapRecipe(context, recipe);
                  }
                },
              );
            },
          );
  }
}
