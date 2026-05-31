import 'package:flutter/material.dart';

class ChangeAddressScreen extends StatelessWidget {
  final List<Map<String, String>> _savedAddresses = [
    {'address': '653 Nostrand Ave.', 'detail': 'Brooklyn, NY 11216'},
    {'address': '123 Main Street', 'detail': 'Manhattan, NY 10001'},
    {'address': '456 Park Avenue', 'detail': 'Queens, NY 11101'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text('Change Address')),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(30),
              ),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search Address',
                  prefixIcon: Icon(Icons.search, color: Colors.grey),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text('Choose a saved place',
                  style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _savedAddresses.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Icon(Icons.location_on_outlined,
                      color: Color(0xFFFF6B4A)),
                  title: Text(_savedAddresses[index]['address']!),
                  subtitle: Text(_savedAddresses[index]['detail']!),
                  trailing: Radio(
                    value: index,
                    groupValue: 0,
                    onChanged: (value) {},
                    activeColor: Color(0xFFFF6B4A),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
