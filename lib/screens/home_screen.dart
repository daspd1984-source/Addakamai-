import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List posts = [
    {'name': 'Rahim Khan', 'time': '2h ago', 'text': 'Sunset cycling at Hatirjheel! Nature is healing.', 'likes': 124},
    {'name': 'Mira Ahmed', 'time': '5h ago', 'text': 'My homemade biryani tonight! Who wants some?', 'likes': 89},
  ];

  List stories = [
    {'name': 'Your Story', 'img': 'https://i.pravatar.cc/150?img=12'},
    {'name': 'Ayesha', 'img': 'https://i.pravatar.cc/150?img=47'},
    {'name': 'Rafi', 'img': 'https://i.pravatar.cc/150?img=13'},
    {'name': 'Nila', 'img': 'https://i.pravatar.cc/150?img=45'},
    {'name': 'Sumon', 'img': 'https://i.pravatar.cc/150?img=68'},
  ];

  void _addPost(String t) {
    if (t.trim().isEmpty) return;
    setState(() {
      posts.insert(0, {'name': 'You', 'time': 'Just now', 'text': t, 'likes': 0});
    });
  }

  void _showDialog() {
    var c = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Create Post'),
        content: TextField(controller: c, maxLines: 3, decoration: InputDecoration(hintText: "What's on your mind?")),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel')),
          ElevatedButton(onPressed: () { _addPost(c.text); Navigator.pop(context); }, child: Text('Post')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.only(top: 10, left: 16, right: 16, bottom: 20),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [Color(0xFF4CAF50), Color(0xFF1565C0)]),
              borderRadius: BorderRadius.only(bottomLeft: Radius.circular(25), bottomRight: Radius.circular(25)),
            ),
            child: Row(
              children: [
                Icon(Icons.chat_bubble, color: Colors.white, size: 32),
                Text(' Adda', style: TextStyle(color: Colors.green[200], fontSize: 28, fontWeight: FontWeight.bold)),
                Text('Kamai', style: TextStyle(color: Colors.blue[200], fontSize: 28, fontWeight: FontWeight.bold)),
                Spacer(),
                Icon(Icons.search, color: Colors.white),
                SizedBox(width: 16),
                Icon(Icons.notifications, color: Colors.white),
                SizedBox(width: 16),
                Icon(Icons.settings, color: Colors.white),
              ],
            ),
          ),
          Container(
            margin: EdgeInsets.all(12),
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Post box', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                SizedBox(height: 10),
                Row(
                  children: [
                    CircleAvatar(backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=12')),
                    SizedBox(width: 10),
                    Expanded(
                      child: GestureDetector(
                        onTap: _showDialog,
                        child: Container(
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(25)),
                          child: Text("What's on your mind?", style: TextStyle(color: Colors.grey)),
                        ),
                      ),
                    ),
                    Icon(Icons.image, color: Colors.teal),
                    SizedBox(width: 8),
                    Icon(Icons.videocam, color: Colors.green),
                    SizedBox(width: 8),
                    Icon(Icons.location_on, color: Colors.teal),
                  ],
                ),
              ],
            ),
          ),
          Padding(padding: EdgeInsets.symmetric(horizontal: 12), child: Text('Stories', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
          Container(
            height: 110,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: stories.length,
              itemBuilder: (_, i) {
                return Container(
                  width: 78,
                  margin: EdgeInsets.all(6),
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          Container(
                            padding: EdgeInsets.all(3),
                            decoration: BoxDecoration(shape: BoxShape.circle, gradient: LinearGradient(colors: [Colors.green, Colors.blue])),
                            child: CircleAvatar(radius: 28, backgroundImage: NetworkImage(stories[i]['img'])),
                          ),
                          if (i == 0)
                            Positioned(bottom: 0, right: 0, child: CircleAvatar(radius: 11, backgroundColor: Colors.blue, child: Icon(Icons.add, size: 16, color: Colors.white))),
                        ],
                      ),
                      SizedBox(height: 4),
                      Text(stories[i]['name'], style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                      Text('Live - 12 watching', style: TextStyle(fontSize: 7, color: Colors.red)),
                    ],
                  ),
                );
              },
            ),
          ),
          Container(
            margin: EdgeInsets.all(12),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(gradient: LinearGradient(colors: [Color(0xFFFFC46B), Color(0xFFF59E0B)]), borderRadius: BorderRadius.circular(18)),
            child: Column(
              children: [
                Row(
                  children: [
                    Icon(Icons.account_balance_wallet, color: Colors.white),
                    SizedBox(width: 8),
                    Text('Wallet\nBalance', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    Spacer(),
                    Text('History >', style: TextStyle(color: Colors.white)),
                  ],
                ),
                Text('10000.00', style: TextStyle(fontSize: 38, fontWeight: FontWeight.bold, color: Colors.amber[100])),
                SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(child: ElevatedButton(onPressed: () { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Add Money khultase... 500 Taka Added!'))); },, child: Text('Add Money'))),
                    SizedBox(width: 10),
                    Expanded(child: ElevatedButton(onPressed: () { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Withdraw Request kora hoise!'))); },, child: Text('Withdraw'))),
                  ],
                ),
              ],
            ),
          ),
          Padding(padding: EdgeInsets.symmetric(horizontal: 12), child: Row(children: [Text('Feed', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)), SizedBox(width: 10), Icon(Icons.sort, size: 18), Text(' Latest')])),
          Column(
            children: posts.map((p) {
              return Container(
                margin: EdgeInsets.all(12),
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=12')),
                        SizedBox(width: 10),
                        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(p['name'], style: TextStyle(fontWeight: FontWeight.bold)), Text(p['time'], style: TextStyle(fontSize: 12, color: Colors.grey))]),
                        Spacer(),
                        Icon(Icons.more_horiz),
                      ],
                    ),
                    SizedBox(height: 8),
                    Text(p['text']),
                    SizedBox(height: 8),
                    Container(
                      height: 150,
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), image: DecorationImage(image: NetworkImage('https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=800'), fit: BoxFit.cover)),
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        GestureDetector(onTap: () { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Post Liked! ❤️'))); }, child: Row(children: [Icon(Icons.thumb_up, color: Colors.teal, size: 20), Text(' Like')])),
                        GestureDetector(onTap: () { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Comment khultase...'))); }, child: Row(children: [Icon(Icons.message, color: Colors.teal, size: 20), Text(' 0')])),
                        GestureDetector(onTap: () { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Share khultase...'))); }, child: Row(children: [Icon(Icons.upload), Text(' Share')])),
                      ],
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
