import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/food_card.dart';
import '../models/food_item.dart';
import '../models/cart_item.dart';
import 'food_detail_screen.dart';
import 'cart_screen.dart';

class MenuScreen extends StatefulWidget {
  final Function(int)? onIndexChange;
  const MenuScreen({super.key, this.onIndexChange});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  String _searchQuery = '';
  String _selectedCategory = 'All';

  final List<FoodItem> _menuItems = [
    FoodItem(
        id: 'm1',
        name: 'Tandoori Chicken Pizza',
        description: 'Spicy tandoori chicken with cheese',
        price: 15.99,
        rating: 4.5,
        imagePath: 'assets/pizza.png',
        category: 'Pizza'),
    FoodItem(
        id: 'm2',
        name: 'Margherita Pizza',
        description: 'Classic cheese and tomato',
        price: 12.99,
        rating: 4.3,
        imagePath: 'assets/pizza.png',
        category: 'Pizza'),
    FoodItem(
        id: 'm3',
        name: 'Beef Burger',
        description: 'Juicy beef patty with lettuce',
        price: 11.99,
        rating: 4.6,
        imagePath: 'assets/burger.png',
        category: 'Burger'),
    FoodItem(
        id: 'm4',
        name: 'Chicken Burger',
        description: 'Grilled chicken with mayo',
        price: 10.99,
        rating: 4.4,
        imagePath: 'assets/burger.png',
        category: 'Burger'),
    FoodItem(
        id: 'm5',
        name: 'Chicken Biryani',
        description: 'Fragrant rice with chicken',
        price: 13.99,
        rating: 4.7,
        imagePath: 'assets/indian.png',
        category: 'Indian'),
    FoodItem(
        id: 'm6',
        name: 'Butter Chicken',
        description: 'Creamy tomato curry',
        price: 14.99,
        rating: 4.8,
        imagePath: 'assets/indian.png',
        category: 'Indian'),
    FoodItem(
        id: 'm7',
        name: 'Pad Thai',
        description: 'Stir-fried rice noodles',
        price: 11.99,
        rating: 4.5,
        imagePath: 'assets/Chinese.png',
        category: 'Chinese'),
    FoodItem(
        id: 'm8',
        name: 'Spring Rolls',
        description: 'Crispy vegetable rolls',
        price: 6.99,
        rating: 4.3,
        imagePath: 'assets/Chinese.png',
        category: 'Chinese'),
  ];

  List<FoodItem> get _filteredItems {
    return _menuItems.where((item) {
      final matchesSearch = _searchQuery.isEmpty ||
          item.name.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesCategory =
          _selectedCategory == 'All' || item.category == _selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final cartModel = Provider.of<CartModel>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Menu'),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: Icon(Icons.shopping_cart_outlined),
                onPressed: () => Navigator.push(context,
                    MaterialPageRoute(builder: (context) => CartScreen())),
              ),
              if (cartModel.itemCount > 0)
                Positioned(
                  right: 4,
                  top: 4,
                  child: Container(
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                        color: Color(0xFFFF6B4A), shape: BoxShape.circle),
                    child: Text('${cartModel.itemCount}',
                        style: TextStyle(color: Colors.white, fontSize: 10)),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            _buildSearchBar(),
            SizedBox(height: 16),
            _buildCategories(),
            SizedBox(height: 16),
            Expanded(
              child: _filteredItems.isEmpty
                  ? Center(child: Text('No items found'))
                  : GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.7,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                      ),
                      itemCount: _filteredItems.length,
                      itemBuilder: (context, index) {
                        return FoodCard(
                          foodItem: _filteredItems[index],
                          onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => FoodDetailScreen(
                                      foodItem: _filteredItems[index]))),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(30),
      ),
      child: TextField(
        onChanged: (value) => setState(() => _searchQuery = value),
        decoration: InputDecoration(
          hintText: 'Search food',
          prefixIcon: Icon(Icons.search, color: Colors.grey),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }

  Widget _buildCategories() {
    final categories = ['All', 'Pizza', 'Burger', 'Indian', 'Chinese'];
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, __) => SizedBox(width: 12),
        itemBuilder: (context, index) {
          return FilterChip(
            label: Text(categories[index]),
            selected: _selectedCategory == categories[index],
            onSelected: (selected) =>
                setState(() => _selectedCategory = categories[index]),
            backgroundColor: Colors.grey.shade100,
            selectedColor: Color(0xFFFF6B4A).withOpacity(0.2),
            checkmarkColor: Color(0xFFFF6B4A),
            labelStyle: TextStyle(
                color: _selectedCategory == categories[index]
                    ? Color(0xFFFF6B4A)
                    : Colors.black87),
          );
        },
      ),
    );
  }
}
