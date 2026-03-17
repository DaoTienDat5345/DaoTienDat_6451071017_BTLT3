import 'package:flutter/material.dart';

class PointerEventScreen extends StatefulWidget {
  const PointerEventScreen({super.key});

  @override
  State<PointerEventScreen> createState() => _PointerEventScreenState();
}

class _PointerEventScreenState extends State<PointerEventScreen> {
  double _x = 0.0;
  double _y = 0.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pointer Events 6451071017')),
      body: Column(
        children: [
          // Hiển thị tọa độ ở phía trên
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text('Tọa độ: (x: ${_x.toStringAsFixed(1)}, y: ${_y.toStringAsFixed(1)})',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ),
          // Vùng bắt sự kiện pointer
          Expanded(
            child: Listener(
              onPointerDown: (PointerDownEvent event) {
                setState(() {
                  _x = event.localPosition.dx;
                  _y = event.localPosition.dy;
                });
              },
              onPointerMove: (PointerMoveEvent event) {
                setState(() {
                  _x = event.localPosition.dx;
                  _y = event.localPosition.dy;
                });
              },
              child: Container(
                width: double.infinity,
                color: Colors.grey[300],
                child: const Center(child: Text('Chạm hoặc di chuyển trong vùng này')),
              ),
            ),
          ),
        ],
      ),
    );
  }
}