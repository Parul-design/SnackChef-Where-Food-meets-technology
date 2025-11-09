// lib/favourites_manager.dart
import 'package:flutter/foundation.dart';

/// Central favourites manager used by Provider throughout the app.
///
/// This class is intentionally backwards-compatible:
/// - toggleFavourite(recipe)  -> toggles presence
/// - addFavourite(recipe)     -> adds if absent
/// - removeFavourite(recipe)  -> removes if present
/// - isFavourite(recipe)      -> checks membership
///
/// `recipe` is a Map<String, dynamic> (same shape you use elsewhere:
/// { 'title': ..., 'image': ..., 'desc': ..., ... })
class FavouritesManager extends ChangeNotifier {
  final List<Map<String, dynamic>> _favourites = [];

  /// Read-only view of favourites
  List<Map<String, dynamic>> get favourites => List.unmodifiable(_favourites);

  /// Toggle: if present remove, otherwise add.
  void toggleFavourite(Map<String, dynamic> recipe) {
    final idx = _indexOfRecipe(recipe);
    if (idx >= 0) {
      _favourites.removeAt(idx);
    } else {
      _favourites.add(_cloneRecipe(recipe));
    }
    notifyListeners();
  }

  /// Add if not present
  void addFavourite(Map<String, dynamic> recipe) {
    if (!_containsRecipe(recipe)) {
      _favourites.add(_cloneRecipe(recipe));
      notifyListeners();
    }
  }

  /// Remove if present
  void removeFavourite(Map<String, dynamic> recipe) {
    final idx = _indexOfRecipe(recipe);
    if (idx >= 0) {
      _favourites.removeAt(idx);
      notifyListeners();
    }
  }

  /// Check by title (defensive: most code uses title as identifier)
  bool isFavourite(Map<String, dynamic> recipe) {
    return _containsRecipe(recipe);
  }

  // ---- Helpers ----

  // Use title as the unique key (matches the rest of your app).
  bool _containsRecipe(Map<String, dynamic> recipe) {
    final title = recipe['title'];
    if (title == null) return false;
    return _favourites.any((r) => r['title'] == title);
  }

  int _indexOfRecipe(Map<String, dynamic> recipe) {
    final title = recipe['title'];
    if (title == null) return -1;
    return _favourites.indexWhere((r) => r['title'] == title);
  }

  // Store a shallow clone to avoid external mutation issues.
  Map<String, dynamic> _cloneRecipe(Map<String, dynamic> recipe) {
    return Map<String, dynamic>.from(recipe);
  }
}
