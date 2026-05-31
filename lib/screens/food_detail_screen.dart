import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/food_item.dart';
import '../models/cart_item.dart';
import 'cart_screen.dart';

class FoodDetailScreen extends StatefulWidget {
  final FoodItem foodItem;
  const FoodDetailScreen({super.key, required this.foodItem});

  @override
  State<FoodDetailScreen> createState() => _FoodDetailScreenState();
}

class _FoodDetailScreenState extends State<FoodDetailScreen> {
  int _quantity = 1;
  String _selectedSize = 'Medium';
  final List<String> _sizes = ['Small', 'Medium', 'Large'];

  @override
  Widget build(BuildContext context) {
    final cartModel = Provider.of<CartModel>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(widget.foodItem.name),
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
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(widget.foodItem.imagePath,
                height: 250, width: double.infinity, fit: BoxFit.cover),
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(widget.foodItem.name,
                            style: TextStyle(
                                fontSize: 24, fontWeight: FontWeight.bold)),
                      ),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Color(0xFFFF6B4A).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.star, size: 16, color: Colors.amber),
                            SizedBox(width: 4),
                            Text(widget.foodItem.rating.toString(),
                                style: TextStyle(fontWeight: FontWeight.bold)),
                            SizedBox(width: 4),
                            Text('(${widget.foodItem.reviewCount} ratings)',
                                style: TextStyle(
                                    fontSize: 12, color: Colors.grey)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Text(
                      '\$${widget.foodItem.price.toStringAsFixed(2)} / per Portion',
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFFF6B4A))),
                  SizedBox(height: 16),
                  Text('Description',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text(widget.foodItem.description,
                      style: TextStyle(color: Colors.grey)),
                  SizedBox(height: 20),
                  Text('Customize your Order',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 12),
                  _buildSizeSelector(),
                  SizedBox(height: 16),
                  _buildQuantitySelector(),
                  SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {
                      for (int i = 0; i < _quantity; i++) {
                        cartModel.addItem(widget.foodItem);
                      }
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                            content: Text(
                                'Added ${_quantity}x ${widget.foodItem.name} to cart')),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFFF6B4A),
                      minimumSize: Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25)),
                    ),
                    child: Text(
                        'Add to Cart - \$${(widget.foodItem.price * _quantity).toStringAsFixed(2)}',
                        style: TextStyle(fontSize: 16, color: Colors.white)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSizeSelector() {
    return Wrap(
      spacing: 12,
      children: _sizes.map((size) {
        return FilterChip(
          label: Text(size),
          selected: _selectedSize == size,
          onSelected: (selected) => setState(() => _selectedSize = size),
          backgroundColor: Colors.grey.shade100,
          selectedColor: Color(0xFFFF6B4A).withOpacity(0.2),
          labelStyle: TextStyle(
              color:
                  _selectedSize == size ? Color(0xFFFF6B4A) : Colors.black87),
        );
      }).toList(),
    );
  }

  Widget _buildQuantitySelector() {
    return Row(
      children: [
        Text('Number of Portions', style: TextStyle(fontSize: 16)),
        Spacer(),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Row(
            children: [
              IconButton(
                icon: Icon(Icons.remove, size: 20),
                onPressed: () => setState(
                    () => _quantity = _quantity > 1 ? _quantity - 1 : 1),
              ),
              Text('$_quantity',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              IconButton(
                icon: Icon(Icons.add, size: 20),
                onPressed: () => setState(() => _quantity++),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
