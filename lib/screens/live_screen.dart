import 'package:flutter/material.dart';

class LiveScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Live Now'), backgroundColor: Colors.red),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          _liveCard('Rahul is Live', 'Dharmanagar Adda', '1.2K watching', Colors.red[100]!),
          SizedBox(height: 16),
          _liveCard('Priya is Live', 'Singing Time', '850 watching', Colors.pink[100]!),
          SizedBox(height: 16),
          _liveCard('Tripura Gaming', 'BGMI Live', '2.5K watching', Colors.orange[100]!),
        ],
      ),
    );
  }

  Widget _liveCard(String title, String subtitle, String viewers, Color color) {
    return Card(
      child: Column(
        children: [
          Container(
            height: 180,
            color: color,
            child: Center(child: Icon(Icons.live_tv, size: 70, color: Colors.red)),
          ),
          ListTile(
            title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text('$subtitle • $viewers'),
            trailing: ElevatedButton(
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Live e Join hoitase... $title'))),
              child: Text('Join'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}
