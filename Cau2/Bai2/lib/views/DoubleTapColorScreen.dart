import 'package:flutter/material.dart';

class DoubleTapColorScreen extends StatefulWidget {
  const DoubleTapColorScreen({super.key});

  @override
  State<DoubleTapColorScreen> createState() => _DoubleTapColorScreenState();
}

class _DoubleTapColorScreenState extends State<DoubleTapColorScreen> {
  // Trạng thái lưu màu sắc
  Color _boxColor = Colors.blue;

  void _toggleColor() {
    setState(() {
      _boxColor = (_boxColor == Colors.blue) ? Colors.red : Colors.blue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Double Tap Demo 6451071017')),
      body: Center(
        child: GestureDetector(
          onDoubleTap: _toggleColor, // Bắt sự kiện chạm 2 lần
          child: Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              color: _boxColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Center(
              child: Text('Double Tap Me',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ),
        ),
      ),
    );
  }
}