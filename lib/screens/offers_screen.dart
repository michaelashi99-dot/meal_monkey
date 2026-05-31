import 'package:flutter/material.dart';
import '../widgets/bottom_nav_bar.dart';

class OffersScreen extends StatelessWidget {
  final Function(int)? onIndexChange;
  const OffersScreen({super.key, this.onIndexChange});

  final List<Map<String, String>> _offers = const [
    {'title': 'Cafe de Noires', 'rating': '4.9 (124 ratings)', 'type': 'Cafe Western Food', 'image': 'assets/offer1.png'},
    {'title': 'Isso', 'rating': '4.9 (124 ratings)', 'type': 'Cafe Western Food', 'image': 'assets/offer2.png'},
    {'title': 'Cafe Beans', 'rating': '4.9 (124 ratings)', 'type': 'Cafe Western Food', 'image': 'assets/offer3.png'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text('Latest Offers')),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: _offers.length,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              image: DecorationImage(image: AssetImage(_offers[index]['image']!), fit: BoxFit.cover),
            ),
            child: Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(colors: [Colors.black.withOpacity(0.5), Colors.transparent]),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_offers[index]['title']!, style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text(_offers[index]['rating']!, style: TextStyle(color: Colors.white70, fontSize: 12)),
                  Text(_offers[index]['type']!, style: TextStyle(color: Colors.white70, fontSize: 12)),
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: BottomNavBar(currentIndex: 1, onTap: onIndexChange ?? (index) {}),
    );
  }
}