import 'package:material_ui/material_ui.dart';
import 'package:recipebook/features/home/models/recipes.dart';

class RecipeInfoScreen extends StatelessWidget {
  const new({super.key, required this.id, required this.recipe});

  final String id;
  final Recipe? recipe;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(recipe!.name)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Image.network(recipe!.image),

            Padding(
              padding: EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text("Ingedients :", style: TextStyle(fontSize: 20)),
                  ...recipe!.ingredients.map((e) => Text(e)),

                  SizedBox(height: 24),

                  Text("Instructions: ", style: TextStyle(fontSize: 20)),
                  ...recipe!.instructions.map((e) => Text("=> $e")),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8,
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Icon(Icons.cookie),
                    SizedBox(width: 4),
                    Text("${recipe!.caloriesPerServing} calories"),

                    SizedBox(width: 16),

                    Icon(Icons.timelapse),
                    SizedBox(width: 4),
                    Text("${recipe!.cookTimeMinutes} mins"),

                    SizedBox(width: 16),

                    Icon(Icons.people),
                    SizedBox(width: 4),
                    Text("${recipe!.servings.toString()} servings"),

                    SizedBox(width: 16),

                    Icon(Icons.star),
                    SizedBox(width: 4),
                    Text(recipe!.rating.toString()),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 2,
              ),
              child: Row(
                children: [
                  ...recipe!.tags.map(
                    (e) => Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: Text(
                        "#$e",
                        style: TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
