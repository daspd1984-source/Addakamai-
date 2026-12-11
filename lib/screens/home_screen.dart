import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ListTile(
                  leading: CircleAvatar(child: Icon(Icons.person)),
                  title: Text('Rahul Das'),
                  subtitle: Text('Dharmanagar, Tripura'),
                  trailing: Icon(Icons.more_vert),
                ),
                Container(
                  height: 200,
                  color: Colors.purple[100],
                  child: Center(
                    child: Icon(Icons.image, size: 80, color: Colors.purple),
                  ),
                ),
                Row(
                  children: [
                    IconButton(icon: Icon(Icons.favorite_border), onPressed: () {}),
                    IconButton(icon: Icon(Icons.comment), onPressed: () {}),
                    IconButton(icon: Icon(Icons.share), onPressed: () {}),
                    Spacer(),
                    IconButton(icon: Icon(Icons.bookmark_border), onPressed: () {}),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: Text('120 Likes • 15 Comments', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: Text('AddaKamai te amar prothom post!'),
                ),
                SizedBox(height: 8),
              ],
            ),
          ),
          SizedBox(height: 16),
          Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ListTile(
                  leading: CircleAvatar(child: Icon(Icons.person)),
                  title: Text('Priya Sharma'),
                  subtitle: Text('Agartala'),
                  trailing: Icon(Icons.more_vert),
                ),
                Container(
                  height: 200,
                  color: Colors.blue[100],
                  child: Center(
                    child: Icon(Icons.image, size: 80, color: Colors.blue),
                  ),
                ),
                Row(
                  children: [
                    IconButton(icon: Icon(Icons.favorite_border), onPressed: () {}),
                    IconButton(icon: Icon(Icons.comment), onPressed: () {}),
                    IconButton(icon: Icon(Icons.share), onPressed: () {}),
                    Spacer(),
                    IconButton(icon: Icon(Icons.bookmark_border), onPressed: () {}),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: Text('250 Likes • 30 Comments', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: Text('Tripura sundor!'),
                ),
                SizedBox(height: 8),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
