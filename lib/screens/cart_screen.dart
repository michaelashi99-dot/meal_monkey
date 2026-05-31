import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/cart_item.dart';
import 'checkout_screen.dart';

class CartScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cartModel = Provider.of<CartModel>(context);

    if (cartModel.items.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text('My Cart')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.shopping_cart_outlined, size: 80, color: Colors.grey),
              SizedBox(height: 16),
              Text('Your cart is empty',
                  style: TextStyle(fontSize: 18, color: Colors.grey)),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFFF6B4A)),
                child:
                    Text('Browse Menu', style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text('My Cart')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: cartModel.items.length,
              itemBuilder: (context, index) {
                final item = cartModel.items[index];
                return _buildCartItem(context, item, cartModel);
              },
            ),
          ),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)
              ],
            ),
            child: Column(
              children: [
                _buildRow('Sub Total',
                    '\$${cartModel.totalAmount.toStringAsFixed(2)}'),
                _buildRow('Delivery Cost', '\$2.00'),
                _buildRow('Discount', '-\$4.00', isDiscount: true),
                Divider(height: 16),
                _buildRow('Total',
                    '\$${(cartModel.totalAmount + 2 - 4).toStringAsFixed(2)}',
                    isTotal: true),
                SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => CheckoutScreen()));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFFF6B4A),
                    minimumSize: Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25)),
                  ),
                  child: Text('Checkout',
                      style: TextStyle(fontSize: 16, color: Colors.white)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCartItem(
      BuildContext context, CartItem item, CartModel cartModel) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 5)
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(item.foodItem.imagePath,
                height: 80, width: 80, fit: BoxFit.cover),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.foodItem.name,
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Text('\$${item.foodItem.price.toStringAsFixed(2)}',
                    style: TextStyle(
                        color: Color(0xFFFF6B4A), fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Row(
            children: [
              IconButton(
                icon:
                    Icon(Icons.remove_circle_outline, color: Color(0xFFFF6B4A)),
                onPressed: () => cartModel.updateQuantity(
                    item.foodItem.id, item.quantity - 1),
              ),
              Text('${item.quantity}',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              IconButton(
                icon: Icon(Icons.add_circle_outline, color: Color(0xFFFF6B4A)),
                onPressed: () => cartModel.updateQuantity(
                    item.foodItem.id, item.quantity + 1),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value,
      {bool isDiscount = false, bool isTotal = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: TextStyle(color: isDiscount ? Colors.green : Colors.grey)),
          Text(value,
              style: TextStyle(
                  fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
                  fontSize: isTotal ? 18 : 14)),
        ],
      ),
    );
  }
}
