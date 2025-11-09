import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'favourites_manager.dart';
import 'splash_screen1.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => FavouritesManager(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SnackChef',
      theme: ThemeData(
        primarySwatch: Colors.orange,
      ),
      home: const SplashScreen1(), // Start from splash 1
    );
  }
}
