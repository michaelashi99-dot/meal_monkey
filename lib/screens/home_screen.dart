import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/food_card.dart';
import '../widgets/category_chip.dart';
import '../models/food_item.dart';
import '../models/cart_item.dart';
import 'food_detail_screen.dart';
import 'menu_screen.dart';
import 'offers_screen.dart';
import 'profile_screen.dart';
import 'more_screen.dart';
import 'cart_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  String _searchQuery = '';
  String _selectedCategory = 'All';

  final List<Map<String, String>> _categories = [
    {'name': 'Sri Lankan', 'image': 'assets/srilankan.png'},
    {'name': 'Italian', 'image': 'assets/italian.png'},
    {'name': 'Chinese', 'image': 'assets/Chinese.png'},
    {'name': 'Indian', 'image': 'assets/indian.png'},
    {'name': 'Burger', 'image': 'assets/burger.png'},
    {'name': 'Pizza', 'image': 'assets/pizza.png'},
  ];

  final List<FoodItem> _popularFoods = [
    FoodItem(
        id: '1',
        name: 'Tandoori Chicken Pizza',
        description: 'Lorem ipsum dolor sit amet',
        price: 15.99,
        rating: 4.5,
        imagePath: 'assets/pizza.png',
        category: 'Pizza'),
    FoodItem(
        id: '2',
        name: 'Classic Beef Burger',
        description: 'Lorem ipsum dolor sit amet',
        price: 12.99,
        rating: 4.8,
        imagePath: 'assets/burger.png',
        category: 'Burger'),
    FoodItem(
        id: '3',
        name: 'Chicken Biryani',
        description: 'Lorem ipsum dolor sit amet',
        price: 13.99,
        rating: 4.6,
        imagePath: 'assets/indian.png',
        category: 'Indian'),
    FoodItem(
        id: '4',
        name: 'Pad Thai Noodles',
        description: 'Lorem ipsum dolor sit amet',
        price: 11.99,
        rating: 4.4,
        imagePath: 'assets/Chinese.png',
        category: 'Chinese'),
  ];

  final List<FoodItem> _recentItems = [
    FoodItem(
        id: '5',
        name: 'Cheese Pizza',
        description: 'Lorem ipsum dolor sit amet',
        price: 14.99,
        rating: 4.7,
        imagePath: 'assets/pizza.png',
        category: 'Pizza'),
    FoodItem(
        id: '6',
        name: 'Spicy Chicken Burger',
        description: 'Lorem ipsum dolor sit amet',
        price: 13.99,
        rating: 4.9,
        imagePath: 'assets/burger.png',
        category: 'Burger'),
    FoodItem(
        id: '7',
        name: 'Butter Chicken',
        description: 'Lorem ipsum dolor sit amet',
        price: 16.99,
        rating: 4.8,
        imagePath: 'assets/indian.png',
        category: 'Indian'),
  ];

  @override
  Widget build(BuildContext context) {
    final cartModel = Provider.of<CartModel>(context);

    if (_currentIndex == 1) return OffersScreen(onIndexChange: _onIndexChange);
    if (_currentIndex == 2) return ProfileScreen(onIndexChange: _onIndexChange);
    if (_currentIndex == 3) return MoreScreen(onIndexChange: _onIndexChange);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Padding(
          padding: EdgeInsets.all(8),
          child: Image.asset('assets/monkeyface.png', height: 30),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Good morning Akila!',
                style: TextStyle(fontSize: 12, color: Colors.grey)),
            Text('Current Location',
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black)),
          ],
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: Icon(Icons.shopping_cart_outlined, color: Colors.black87),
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
                      color: Color(0xFFFF6B4A),
                      shape: BoxShape.circle,
                    ),
                    constraints: BoxConstraints(minWidth: 16, minHeight: 16),
                    child: Text(
                      '${cartModel.itemCount}',
                      style: TextStyle(color: Colors.white, fontSize: 10),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSearchBar(),
              SizedBox(height: 20),
              Text('Offers',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              _buildOffersCarousel(),
              SizedBox(height: 20),
              Text('Categories',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              _buildCategories(),
              SizedBox(height: 20),
              _buildSectionHeader('Popular Restaurants', 'View all'),
              SizedBox(height: 10),
              _buildPopularFoods(),
              SizedBox(height: 20),
              _buildSectionHeader('Recent Items', 'View all'),
              SizedBox(height: 10),
              _buildRecentItems(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: _onIndexChange,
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

  Widget _buildOffersCarousel() {
    return SizedBox(
      height: 150,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _buildOfferCard('assets/offer1.png', '30% OFF', 'on all pizzas'),
          SizedBox(width: 12),
          _buildOfferCard(
              'assets/offer2.png', 'Free Delivery', 'on orders above \$20'),
          SizedBox(width: 12),
          _buildOfferCard('assets/offer3.png', 'Buy 1 Get 1', 'on burgers'),
        ],
      ),
    );
  }

  Widget _buildOfferCard(String imagePath, String title, String subtitle) {
    return Container(
      width: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: DecorationImage(image: AssetImage(imagePath), fit: BoxFit.cover),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
              colors: [Colors.black.withOpacity(0.4), Colors.transparent]),
        ),
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(title,
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18)),
              Text(subtitle,
                  style: TextStyle(color: Colors.white70, fontSize: 12)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategories() {
    return SizedBox(
      height: 50,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          CategoryChip(
              label: 'All',
              imagePath: 'assets/food.png',
              isSelected: _selectedCategory == 'All',
              onTap: () => setState(() => _selectedCategory = 'All')),
          ..._categories.map((cat) => CategoryChip(
              label: cat['name']!,
              imagePath: cat['image']!,
              isSelected: _selectedCategory == cat['name'],
              onTap: () => setState(() => _selectedCategory = cat['name']!))),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, String action) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        TextButton(
            onPressed: () {},
            child: Text(action, style: TextStyle(color: Color(0xFFFF6B4A)))),
      ],
    );
  }

  Widget _buildPopularFoods() {
    return SizedBox(
      height: 210,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _popularFoods.length,
        separatorBuilder: (_, __) => SizedBox(width: 12),
        itemBuilder: (context, index) {
          return SizedBox(
            width: 150,
            child: FoodCard(
              foodItem: _popularFoods[index],
              onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) =>
                          FoodDetailScreen(foodItem: _popularFoods[index]))),
            ),
          );
        },
      ),
    );
  }

  Widget _buildRecentItems() {
    return Column(
      children: _recentItems
          .map((item) => Padding(
                padding: EdgeInsets.only(bottom: 12),
                child: FoodCard(
                    foodItem: item,
                    onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                FoodDetailScreen(foodItem: item)))),
              ))
          .toList(),
    );
  }

  void _onIndexChange(int index) {
    setState(() {
      _currentIndex = index;
    });
  }
}
