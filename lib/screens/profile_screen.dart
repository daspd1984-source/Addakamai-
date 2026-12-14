import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profile'), backgroundColor: Colors.teal),
      body: Column(
        children: [
          SizedBox(height: 20),
          CircleAvatar(radius: 50, child: Icon(Icons.person, size: 60)),
          SizedBox(height: 10),
          Text('Your Name', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          Text('@dharmanagar_user', style: TextStyle(color: Colors.grey)),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _stat('120', 'Posts'),
              _stat('1.2K', 'Followers'),
              _stat('300', 'Following'),
            ],
          ),
          SizedBox(height: 20),
          ListTile(leading: Icon(Icons.settings), title: Text('Settings'), onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Settings khultase...')))),
          ListTile(leading: Icon(Icons.bookmark), title: Text('Saved'), onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Saved khultase...')))),
          ListTile(leading: Icon(Icons.logout), title: Text('Logout'), onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Logout hoitase...')))),
        ],
      ),
    );
  }

  Widget _stat(String num, String label) {
    return Column(children: [Text(num, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)), Text(label)]);
  }
}
