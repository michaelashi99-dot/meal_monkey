import 'package:flutter/material.dart';
import '../widgets/bottom_nav_bar.dart';

class ProfileScreen extends StatelessWidget {
  final Function(int)? onIndexChange;
  const ProfileScreen({super.key, this.onIndexChange});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text('Profile')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(24),
              color: Color(0xFFFF6B4A).withOpacity(0.05),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: AssetImage('assets/profilepic.png'),
                  ),
                  SizedBox(height: 12),
                  Text('Emilia Clarke',
                      style:
                          TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  TextButton(
                    onPressed: () {},
                    child: Text('Edit Profile',
                        style: TextStyle(color: Color(0xFFFF6B4A))),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  _buildProfileField(
                      'Name', 'Emilia Clarke', Icons.person_outline),
                  _buildProfileField(
                      'Email', 'emiliaclarke@email.com', Icons.email_outlined),
                  _buildProfileField(
                      'Mobile No', '+1 234 567 8900', Icons.phone_outlined),
                  _buildProfileField('Address', 'No 23, 6th Lane, Colombo 03',
                      Icons.location_on_outlined),
                  _buildProfileField(
                      'Password', '**********', Icons.lock_outline,
                      obscure: true),
                  SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFFF6B4A),
                      minimumSize: Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25)),
                    ),
                    child: Text('Save', style: TextStyle(color: Colors.white)),
                  ),
                  SizedBox(height: 16),
                  OutlinedButton.icon(
                    onPressed: () {
                      Navigator.popUntil(context, (route) => route.isFirst);
                    },
                    icon: Icon(Icons.logout, color: Colors.red),
                    label:
                        Text('Sign Out', style: TextStyle(color: Colors.red)),
                    style: OutlinedButton.styleFrom(
                      minimumSize: Size(double.infinity, 50),
                      side: BorderSide(color: Colors.red),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar:
          BottomNavBar(currentIndex: 2, onTap: onIndexChange ?? (index) {}),
    );
  }

  Widget _buildProfileField(String label, String value, IconData icon,
      {bool obscure = false}) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: TextEditingController(text: value),
        obscureText: obscure,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          prefixIcon: Icon(icon),
        ),
      ),
    );
  }
}
