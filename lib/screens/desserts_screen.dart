import 'package:flutter/material.dart';
import '../widgets/food_card.dart';
import '../models/food_item.dart';
import 'food_detail_screen.dart';

class DessertsScreen extends StatelessWidget {
  final List<FoodItem> _desserts = [
    FoodItem(
        id: 'd1',
        name: 'Chocolate Cake',
        description: 'Rich chocolate layered cake',
        price: 7.99,
        rating: 4.9,
        imagePath: 'assets/dessert1.png',
        category: 'Desserts',
        reviewCount: 256),
    FoodItem(
        id: 'd2',
        name: 'Cheesecake',
        description: 'Creamy New York style',
        price: 6.99,
        rating: 4.8,
        imagePath: 'assets/dessert2.png',
        category: 'Desserts',
        reviewCount: 189),
    FoodItem(
        id: 'd3',
        name: 'Ice Cream Sundae',
        description: 'Vanilla with chocolate sauce',
        price: 5.99,
        rating: 4.7,
        imagePath: 'assets/dessert3.png',
        category: 'Desserts',
        reviewCount: 312),
    FoodItem(
        id: 'd4',
        name: 'Fruit Tart',
        description: 'Fresh fruits with custard',
        price: 8.99,
        rating: 4.9,
        imagePath: 'assets/dessert4.png',
        category: 'Desserts',
        reviewCount: 145),
    FoodItem(
        id: 'd5',
        name: 'Brownie',
        description: 'Warm chocolate brownie',
        price: 4.99,
        rating: 4.8,
        imagePath: 'assets/desserts.png',
        category: 'Desserts',
        reviewCount: 278),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text('Desserts')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.7,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: _desserts.length,
          itemBuilder: (context, index) {
            return FoodCard(
              foodItem: _desserts[index],
              onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) =>
                          FoodDetailScreen(foodItem: _desserts[index]))),
            );
          },
        ),
      ),
    );
  }
}
