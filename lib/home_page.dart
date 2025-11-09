import 'package:flutter/material.dart';
import 'recipes_screen.dart';
import 'favorites_screen.dart';
import 'profile_screen.dart';
import 'favourites_manager.dart';

import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _index = 0;

  final List<Map<String, dynamic>> _recipes = [
    {
      'title': 'Burger',
      'image': 'assets/images/recipe1.jpg',
      'ingredients': ['Bun', 'Patty', 'Cheese', 'Lettuce'],
      'steps': ['Toast buns', 'Cook patty', 'Assemble and serve'],
      'desc': 'Tasty burger'
    },
    {
      'title': 'Pasta',
      'image': 'assets/images/recipe2.jpg',
      'ingredients': ['Pasta', 'Cream', 'Garlic'],
      'steps': ['Boil pasta', 'Prepare sauce', 'Mix & serve'],
      'desc': 'Creamy pasta'
    },
    {
      'title': 'Salad',
      'image': 'assets/images/recipe3.jpg',
      'ingredients': ['Lettuce', 'Cucumber', 'Tomato'],
      'steps': ['Chop', 'Toss with dressing'],
      'desc': 'Fresh salad'
    },
    {
      'title': 'Pizza',
      'image': 'assets/images/recipe4.jpg',
      'ingredients': ['Dough', 'Sauce', 'Cheese'],
      'steps': ['Prepare base', 'Add toppings', 'Bake'],
      'desc': 'Delicious pizza'
    },
    {
      'title': 'Dragon Fruit Smoothie',
      'image': 'assets/images/recipe5.jpg',
      'ingredients': ['Dragon fruit', 'Milk', 'Honey'],
      'steps': ['Blend', 'Serve chilled'],
      'desc': 'Refreshing smoothie'
    },
    {
      'title': 'Fruit Cake',
      'image': 'assets/images/recipe6.jpg',
      'ingredients': ['Flour', 'Eggs', 'Sugar', 'Fruits'],
      'steps': ['Mix', 'Bake'],
      'desc': 'Moist fruit cake'
    },
  ];

  @override
  Widget build(BuildContext context) {
    final favManager = Provider.of<FavouritesManager>(context);

    final pages = [
      RecipesScreen(recipes: _recipes, favouritesManager: favManager),
      FavoritesScreen(favouritesManager: favManager),  // ✅ this will now work
      ProfileScreen(onLogout: () {
        Navigator.pushReplacementNamed(context, '/');
      }),
    ];


    return Scaffold(
      body: pages[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        selectedItemColor: Colors.orange,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.restaurant), label: 'Recipes'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favorites'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
