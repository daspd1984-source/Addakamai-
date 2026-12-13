import 'package:flutter/material.dart';

class ChatScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Chats'), backgroundColor: Colors.purple),
      body: ListView(
        children: [
          _chatTile(context, 'Rahul - Dharmanagar', 'Kita khobor?', '2m', '3'),
          _chatTile(context, 'Priya', 'Reels ta dekhso?', '10m', '1'),
          _chatTile(context, 'Tripura Adda Group', 'Amit: Kal meet korbi?', '1h', '12'),
          _chatTile(context, 'Mama', 'Bari ay', '2h', ''),
        ],
      ),
    );
  }

  Widget _chatTile(BuildContext context, String name, String msg, String time, String count) {
    return ListTile(
      onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Chat khultase... $name'))),
      leading: CircleAvatar(child: Icon(Icons.person), backgroundColor: Colors.purple[100]),
      title: Text(name, style: TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(msg),
      trailing: Column(
        children: [
          Text(time),
          if (count.isNotEmpty) CircleAvatar(radius: 10, backgroundColor: Colors.purple, child: Text(count, style: TextStyle(fontSize: 10, color: Colors.white))),
        ],
      ),
    );
  }
}
