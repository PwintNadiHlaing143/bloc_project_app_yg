import 'package:flutter/material.dart';

class FavoriteProvider extends ChangeNotifier {
  final Set<int> favoriteItemIds = {};
  List<int> get favoriteItems => favoriteItemIds.toList();
  Set<int> get favoriteItemIdsSet => favoriteItemIds;
  bool isFavorite(int productId) {
    return favoriteItemIds.contains(productId);
  }

  void toggleFavorite(int productId) {
    if (favoriteItemIds.contains(productId)) {
      favoriteItemIds.remove(productId);
    } else {
      favoriteItemIds.add(productId);
    }
    notifyListeners();
  }
}
