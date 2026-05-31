import 'package:flutter/material.dart';
import 'food_item.dart';

class CartItem {
  final FoodItem foodItem;
  int quantity;

  CartItem({
    required this.foodItem,
    this.quantity = 1,
  });

  double get totalPrice => foodItem.price * quantity;
}

class CartModel extends ChangeNotifier {
  List<CartItem> _items = [];

  List<CartItem> get items => _items;

  int get itemCount => _items.length;

  double get totalAmount {
    double total = 0;
    for (var item in _items) {
      total += item.totalPrice;
    }
    return total;
  }

  void addItem(FoodItem foodItem) {
    int index = _items.indexWhere((item) => item.foodItem.id == foodItem.id);
    if (index != -1) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(foodItem: foodItem));
    }
    notifyListeners();
  }

  void removeItem(String id) {
    _items.removeWhere((item) => item.foodItem.id == id);
    notifyListeners();
  }

  void updateQuantity(String id, int newQuantity) {
    int index = _items.indexWhere((item) => item.foodItem.id == id);
    if (index != -1 && newQuantity > 0) {
      _items[index].quantity = newQuantity;
    } else if (newQuantity == 0) {
      removeItem(id);
    }
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  int getTotalQuantity() {
    int total = 0;
    for (var item in _items) {
      total += item.quantity;
    }
    return total;
  }
}
