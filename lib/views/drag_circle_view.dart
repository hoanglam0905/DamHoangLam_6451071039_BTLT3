import 'package:flutter/material.dart';

class DragCircleView extends StatefulWidget {
  const DragCircleView({super.key});

  @override
  State<DragCircleView> createState() => _DragCircleViewState();
}

class _DragCircleViewState extends State<DragCircleView> {

  double top = 100;
  double left = 100;

  final double size = 80;

  @override
  Widget build(BuildContext context) {

    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(title: const Text("Drag Circle - 6451071039")),
      body: Stack(
        children: [
          Positioned(
            top: top,
            left: left,
            child: GestureDetector(
              onPanUpdate: (details) {
                setState(() {

                  top += details.delta.dy;
                  left += details.delta.dx;

                  // 🚫 Giới hạn không cho ra ngoài màn hình
                  if (top < 0) top = 0;
                  if (left < 0) left = 0;
                  if (top > screenHeight - size - 100) {
                    top = screenHeight - size - 100;
                  }
                  if (left > screenWidth - size) {
                    left = screenWidth - size;
                  }

                });
              },
              child: Container(
                width: size,
                height: size,
                decoration: const BoxDecoration(
                  color: Colors.blue,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}