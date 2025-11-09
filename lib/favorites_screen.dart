import 'package:flutter/material.dart';
import 'favourites_manager.dart';

class FavoritesScreen extends StatelessWidget {
  final FavouritesManager favouritesManager;

  const FavoritesScreen({Key? key, required this.favouritesManager})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final favorites = favouritesManager.favourites;

    return Scaffold(
      appBar: AppBar(title: const Text('Your Favorites')),
      body: favorites.isEmpty
          ? const Center(child: Text('No favourites yet!'))
          : ListView.builder(
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          final recipe = favorites[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: Image.asset(recipe['image'], width: 60, height: 60),
              title: Text(recipe['title']),
              subtitle: Text(recipe['desc']),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () {
                  favouritesManager.removeFavourite(recipe);
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
