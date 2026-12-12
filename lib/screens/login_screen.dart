import 'package:flutter/material.dart';
import '../main.dart';
class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.video_collection, size: 80, color: Colors.teal),
            SizedBox(height: 10),
            Text('AddaKamai', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.teal)),
            Text('Dharmanagar er Adda', style: TextStyle(color: Colors.grey)),
            SizedBox(height: 40),
            TextField(decoration: InputDecoration(labelText: 'Phone Number', border: OutlineInputBorder(), prefixIcon: Icon(Icons.phone))),
            SizedBox(height: 16),
            TextField(obscureText: true, decoration: InputDecoration(labelText: 'Password', border: OutlineInputBorder(), prefixIcon: Icon(Icons.lock))),
            SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                onPressed: () {
  Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage()));
                },
                child: Text('Login', style: TextStyle(fontSize: 18, color: Colors.white)),
              ),
            ),
            SizedBox(height: 12),
            TextButton(onPressed: () {}, child: Text('New user? Sign Up')),
          ],
        ),
      ),
    );
  }
}
