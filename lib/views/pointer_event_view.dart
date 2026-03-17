import 'package:flutter/material.dart';

class PointerEventView extends StatefulWidget {
  const PointerEventView({super.key});

  @override
  State<PointerEventView> createState() => _PointerEventViewState();
}

class _PointerEventViewState extends State<PointerEventView> {

  double x = 0;
  double y = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pointer Event Demo - 6451071039"),
      ),
      body: Column(
        children: [

          Text("X: $x  Y: $y"),

          Expanded(
            child: Listener(
              onPointerDown: (event) {
                setState(() {
                  x = event.position.dx;
                  y = event.position.dy;
                });
              },
              child: Container(
                color: Colors.grey[300],
              ),
            ),
          )

        ],
      ),
    );
  }
}