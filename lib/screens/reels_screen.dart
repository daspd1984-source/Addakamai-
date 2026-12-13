import 'package:flutter/material.dart';

class ReelsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: PageView.builder(
        scrollDirection: Axis.vertical,
        itemCount: 3,
        itemBuilder: (context, index) {
          List<Color> colors = [Colors.purple, Colors.blue, Colors.pink];
          List<String> names = ['@rahul_reels', '@priya_official', '@tripura_boy'];
          List<String> captions = [
            'Dharmanagar er adda! 🔥',
            'Agartala vlog ❤️',
            'Tripura sundor place!',
          ];
          return Stack(
            children: [
              Container(
                color: colors[index],
                child: Center(
                  child: Icon(Icons.play_circle_fill, size: 100, color: Colors.white70),
                ),
              ),
              Positioned(
                bottom: 20,
                left: 16,
                right: 80,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(names[index], style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                    SizedBox(height: 8),
                    Text(captions[index], style: TextStyle(color: Colors.white, fontSize: 16)),
                  ],
                ),
              ),
              Positioned(
                bottom: 20,
                right: 16,
                child: Column(
                  children: [
                    GestureDetector(onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Reel Liked! ❤️'))), child: Icon(Icons.favorite, color: Colors.white, size: 32)),
                    Text('1.2K', style: TextStyle(color: Colors.white)),
                    SizedBox(height: 16),
                    GestureDetector(onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Reel Comment khultase...'))), child: Icon(Icons.comment, color: Colors.white, size: 32)),
                    Text('150', style: TextStyle(color: Colors.white)),
                    SizedBox(height: 16),
                    GestureDetector(onTap: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Reel Share khultase...'))), child: Icon(Icons.share, color: Colors.white, size: 32)),
                    Text('Share', style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
