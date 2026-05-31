import 'package:flutter/material.dart';
import '../widgets/bottom_nav_bar.dart';
import 'notifications_screen.dart';
import 'about_us_screen.dart';
import 'payment_details_screen.dart';
import 'change_address_screen.dart';

class MoreScreen extends StatelessWidget {
  final Function(int)? onIndexChange;
  MoreScreen({super.key, this.onIndexChange});

  final List<Map<String, dynamic>> _menuItems = [
    {'icon': Icons.notifications_outlined, 'title': 'Notifications', 'screen': NotificationsScreen()},
    {'icon': Icons.credit_card_outlined, 'title': 'Payment Details', 'screen': PaymentDetailsScreen()},
    {'icon': Icons.location_on_outlined, 'title': 'Change Address', 'screen': ChangeAddressScreen()},
    {'icon': Icons.info_outline, 'title': 'About Us', 'screen': AboutUsScreen()},
    {'icon': Icons.logout, 'title': 'Sign Out', 'screen': null},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text('More')),
      body: ListView.separated(
        padding: EdgeInsets.all(16),
        itemCount: _menuItems.length,
        separatorBuilder: (_, __) => Divider(),
        itemBuilder: (context, index) {
          final item = _menuItems[index];
          return ListTile(
            leading: Icon(item['icon'], color: Color(0xFFFF6B4A)),
            title: Text(item['title'], style: TextStyle(fontSize: 16)),
            trailing: Icon(Icons.chevron_right, color: Colors.grey),
            onTap: () {
              if (item['title'] == 'Sign Out') {
                Navigator.popUntil(context, (route) => route.isFirst);
              } else {
                Navigator.push(context, MaterialPageRoute(builder: (context) => item['screen']));
              }
            },
          );
        },
      ),
      bottomNavigationBar: BottomNavBar(currentIndex: 3, onTap: onIndexChange ?? (index) {}),
    );
  }
}