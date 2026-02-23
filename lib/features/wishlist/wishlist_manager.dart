import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class WishlistManager extends ChangeNotifier {
  final List<Map<String, String>> _wishlist = [];

  /// Public getter
  List<Map<String, String>> get wishlistItems => _wishlist;

  WishlistManager() {
    _loadWishlist(); // load wishlist on app start
  }

  /// Check if product is in wishlist
  bool isInWishlist(Map<String, String> product) {
    return _wishlist.any((p) => p["name"] == product["name"]);
  }

  /// Add or remove product
  void toggleWishlist(Map<String, String> product) {
    if (isInWishlist(product)) {
      _wishlist.removeWhere((p) => p["name"] == product["name"]);
    } else {
      _wishlist.add(product);
    }
    _saveWishlist();
    notifyListeners();
  }

  /// Save wishlist locally
  Future<void> _saveWishlist() async {
    final prefs = await SharedPreferences.getInstance();
    final String encodedData = jsonEncode(_wishlist);
    await prefs.setString('wishlist', encodedData);
  }

  /// Load wishlist from local storage
  Future<void> _loadWishlist() async {
    final prefs = await SharedPreferences.getInstance();
    final String? encodedData = prefs.getString('wishlist');
    if (encodedData != null) {
      final List<dynamic> decodedList = jsonDecode(encodedData);
      _wishlist.clear();
      _wishlist.addAll(decodedList.map((e) => Map<String, String>.from(e)));
      notifyListeners();
    }
  }

  /// Clear wishlist
  void clearWishlist() {
    _wishlist.clear();
    _saveWishlist();
    notifyListeners();
  }
}
