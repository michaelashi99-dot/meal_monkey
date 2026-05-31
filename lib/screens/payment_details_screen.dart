import 'package:flutter/material.dart';

class PaymentDetailsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text('Payment Details')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Customize your payment method',
                style: TextStyle(color: Colors.grey)),
            SizedBox(height: 20),
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade200),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Radio(
                          value: true,
                          groupValue: true,
                          onChanged: (value) {},
                          activeColor: Color(0xFFFF6B4A)),
                      Expanded(child: Text('Cash/Card on delivery')),
                    ],
                  ),
                  Divider(),
                  Row(
                    children: [
                      Radio(
                          value: false,
                          groupValue: true,
                          onChanged: (value) {},
                          activeColor: Color(0xFFFF6B4A)),
                      Image.asset('assets/visacard.png', height: 30),
                      SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('VISA',
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          Text('**** **** **** 2187',
                              style: TextStyle(color: Colors.grey)),
                        ],
                      ),
                      Spacer(),
                      TextButton(
                        onPressed: () {},
                        child: Text('Delete',
                            style: TextStyle(color: Colors.red, fontSize: 12)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            TextButton.icon(
              onPressed: () {},
              icon: Icon(Icons.add_circle_outline, color: Color(0xFFFF6B4A)),
              label: Text('Add Another Credit/Debit Card',
                  style: TextStyle(color: Color(0xFFFF6B4A))),
            ),
          ],
        ),
      ),
    );
  }
}
