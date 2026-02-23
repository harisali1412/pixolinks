import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartManager extends ChangeNotifier {
  final List<Map<String, dynamic>> _cart = [];

  double _discountPercent = 0;

  double get discountPercent => _discountPercent;

  List<Map<String, dynamic>> get cartItems => _cart;

  CartManager() {
    loadCart();
  }

  Future<void> saveCart() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString("cart", jsonEncode(_cart));
  }

  Future<void> loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString("cart");

    if (data != null) {
      _cart.clear();
      _cart.addAll(List<Map<String, dynamic>>.from(jsonDecode(data)));
      notifyListeners();
    }
  }

  void addToCart(Map<String, dynamic> product) {
    final existingIndex = _cart.indexWhere(
      (p) =>
          p["name"] == product["name"] &&
          p["color"] == product["color"] &&
          p["size"] == product["size"],
    );

    if (existingIndex >= 0) {
      _cart[existingIndex]["quantity"] += product["quantity"];
    } else {
      _cart.add(product);
    }

    notifyListeners();
    saveCart();
  }

  void removeFromCart(Map<String, dynamic> product) {
    _cart.removeWhere(
      (p) =>
          p["name"] == product["name"] &&
          p["color"] == product["color"] &&
          p["size"] == product["size"],
    );
    notifyListeners();
    saveCart();
  }

  void increaseQuantity(Map<String, dynamic> product) {
    final index = _cart.indexWhere(
      (p) =>
          p["name"] == product["name"] &&
          p["color"] == product["color"] &&
          p["size"] == product["size"],
    );

    if (index >= 0) {
      _cart[index]["quantity"]++;
      notifyListeners();
      saveCart();
    }
  }

  void decreaseQuantity(Map<String, dynamic> product) {
    final index = _cart.indexWhere(
      (p) =>
          p["name"] == product["name"] &&
          p["color"] == product["color"] &&
          p["size"] == product["size"],
    );

    if (index >= 0) {
      if (_cart[index]["quantity"] > 1) {
        _cart[index]["quantity"]--;
      } else {
        _cart.removeAt(index);
      }
      notifyListeners();
      saveCart();
    }
  }

  void clearCart() {
    _cart.clear();
    notifyListeners();
    saveCart();
  }

  void applyCoupon(String code) {
    if (code == "PIX10") {
      _discountPercent = 10;
    } else if (code == "PIX20") {
      _discountPercent = 20;
    } else {
      _discountPercent = 0;
    }
    notifyListeners();
  }

  int get totalItems =>
      _cart.fold<int>(0, (sum, item) => sum + (item["quantity"] as int));

  double get totalPrice => _cart.fold<double>(
    0.0,
    (sum, item) =>
        sum + ((item["quantity"] as int) * double.parse(item["price"])),
  );

  double get discountAmount => totalPrice * (_discountPercent / 100);

  double get finalTotal => totalPrice - discountAmount;
}
