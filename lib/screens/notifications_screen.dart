import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  final List<Map<String, String>> _notifications = [
    {'message': 'Your orders has been picked up Now', 'time': 'Now'},
    {'message': 'Your order has been delivered', 'time': '1 h ago'},
    {'message': 'Lorem ipsum dolor sit amet, consectetur', 'time': '3 h ago'},
    {'message': 'Lorem ipsum dolor sit amet, consectetur', 'time': '5h ago'},
    {
      'message': 'Lorem ipsum dolor sit amet, consectetur',
      'time': '05 Sep 2020'
    },
    {
      'message': 'Lorem ipsum dolor sit amet, consectetur',
      'time': '12 Aug 2020'
    },
    {
      'message': 'Lorem ipsum dolor sit amet, consectetur',
      'time': '20 Jul 2020'
    },
    {
      'message': 'Lorem ipsum dolor sit amet, consectetur',
      'time': '12 Jul 2020'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text('Notifications')),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: _notifications.length,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.only(bottom: 12),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: index == 0
                  ? Color(0xFFFF6B4A).withOpacity(0.05)
                  : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: index == 0 ? Color(0xFFFF6B4A) : Colors.transparent,
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(_notifications[index]['message']!),
                      SizedBox(height: 4),
                      Text(
                        _notifications[index]['time']!,
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
