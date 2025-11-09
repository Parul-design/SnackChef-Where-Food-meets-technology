import 'package:flutter/material.dart';
import 'favourites_manager.dart';

class RecipeDetailScreen extends StatelessWidget {
  final Map<String, dynamic> recipe;
  final FavouritesManager favouritesManager;

  const RecipeDetailScreen({
    Key? key,
    required this.recipe,
    required this.favouritesManager,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isFav = favouritesManager.isFavourite(recipe);

    return Scaffold(
      appBar: AppBar(
        title: Text(recipe['title']),
        actions: [
          IconButton(
            icon: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: Colors.white,
            ),
            onPressed: () {
              favouritesManager.toggleFavourite(recipe);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(recipe['image'], width: double.infinity, height: 250, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(recipe['title'], style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text(recipe['desc'], style: const TextStyle(fontSize: 16, color: Colors.black54)),
                  const Divider(height: 30, thickness: 1),
                  const Text('Ingredients:', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  ...recipe['ingredients'].map<Widget>((item) => Text('• $item')).toList(),
                  const Divider(height: 30, thickness: 1),
                  const Text('Steps:', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  ...recipe['steps'].map<Widget>((step) => Text('• $step')).toList(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
