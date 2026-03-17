import 'package:flutter/material.dart';

class TapDemoScreen extends StatelessWidget {
  const TapDemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. AppBar với tiêu đề 'Tap Demo'
      appBar: AppBar(
        title: const Text('Tap Demo 6451071017'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        // 2. Sử dụng GestureDetector để bắt sự kiện chạm
        child: GestureDetector(
          onTap: () {
            // 3. Hiển thị SnackBar khi được tap
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('You tapped the box!'),
                duration: Duration(seconds: 1),
              ),
            );
          },
          // 4. Container nằm ở giữa màn hình
          child: Container(
            padding: const EdgeInsets.all(12.0),
            decoration: BoxDecoration(
              color: Colors.blueAccent,
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: const Text(
              'Tap Me!',
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
          ),
        ),
      ),
    );
  }
}