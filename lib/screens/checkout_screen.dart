import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/cart_item.dart';
import 'add_card_screen.dart';
import 'order_success_screen.dart';

class CheckoutScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cartModel = Provider.of<CartModel>(context);
    final subtotal = cartModel.totalAmount;
    final delivery = 2.0;
    final discount = 4.0;
    final total = subtotal + delivery - discount;

    return Scaffold(
      appBar: AppBar(title: Text('Checkout')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSection(
                'Delivery Address',
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('653 Nostrand Ave.,',
                                  style:
                                      TextStyle(fontWeight: FontWeight.bold)),
                              Text('Brooklyn, NY 11216',
                                  style: TextStyle(color: Colors.grey)),
                            ],
                          ),
                        ),
                        TextButton(
                          onPressed: () {},
                          child: Text('Change',
                              style: TextStyle(color: Color(0xFFFF6B4A))),
                        ),
                      ],
                    ),
                  ],
                )),
            _buildSection(
                'Payment method',
                Column(
                  children: [
                    Row(
                      children: [
                        Radio(
                            value: true,
                            groupValue: true,
                            onChanged: (value) {},
                            activeColor: Color(0xFFFF6B4A)),
                        Expanded(child: Text('Cash on delivery')),
                      ],
                    ),
                    Row(
                      children: [
                        Radio(
                            value: false,
                            groupValue: true,
                            onChanged: (value) {},
                            activeColor: Color(0xFFFF6B4A)),
                        Image.asset('assets/visacard.png', height: 24),
                        SizedBox(width: 8),
                        Text('VISA **** **** **** 2187'),
                        Spacer(),
                        TextButton(
                          onPressed: () {},
                          child: Text('Delete',
                              style: TextStyle(color: Colors.red)),
                        ),
                      ],
                    ),
                    TextButton.icon(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => AddCardScreen()));
                      },
                      icon: Icon(Icons.add_circle_outline,
                          color: Color(0xFFFF6B4A)),
                      label: Text('Add Another Credit/Debit Card',
                          style: TextStyle(color: Color(0xFFFF6B4A))),
                    ),
                  ],
                )),
            _buildSection(
                'Order Summary',
                Column(
                  children: [
                    _buildSummaryRow(
                        'Sub Total', '\$${subtotal.toStringAsFixed(2)}'),
                    _buildSummaryRow(
                        'Delivery Cost', '\$${delivery.toStringAsFixed(2)}'),
                    _buildSummaryRow(
                        'Discount', '-\$${discount.toStringAsFixed(2)}',
                        isDiscount: true),
                    Divider(height: 16),
                    _buildSummaryRow('Total', '\$${total.toStringAsFixed(2)}',
                        isTotal: true),
                  ],
                )),
            Padding(
              padding: EdgeInsets.all(16),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (context) => OrderSuccessScreen()));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFFF6B4A),
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25)),
                ),
                child: Text('Send Order',
                    style: TextStyle(fontSize: 16, color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, Widget child) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Colors.grey.shade100)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value,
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
