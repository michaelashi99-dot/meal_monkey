import 'package:flutter/material.dart';

class AddCardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Credit/Debit Card')),
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          children: [
            _buildTextField(
                'Card Number', '1234 5678 9012 3456', Icons.credit_card),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                    child: _buildTextField(
                        'Expiry MM YY', '12/25', Icons.calendar_today)),
                SizedBox(width: 16),
                Expanded(
                    child: _buildTextField(
                        'Security Code', '123', Icons.lock_outline,
                        obscure: true)),
              ],
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                    child: _buildTextField(
                        'First Name', 'John', Icons.person_outline)),
                SizedBox(width: 16),
                Expanded(
                    child: _buildTextField(
                        'Last Name', 'Doe', Icons.person_outline)),
              ],
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Checkbox(
                    value: false,
                    onChanged: (value) {},
                    activeColor: Color(0xFFFF6B4A)),
                Text('You can remove this card'),
              ],
            ),
            SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFFF6B4A),
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25)),
              ),
              child: Text('+ Add Card',
                  style: TextStyle(fontSize: 16, color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, String hint, IconData icon,
      {bool obscure = false}) {
    return TextField(
      obscureText: obscure,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        prefixIcon: Icon(icon),
      ),
    );
  }
}
