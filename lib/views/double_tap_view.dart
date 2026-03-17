import 'package:flutter/material.dart';

class DoubleTapView extends StatefulWidget {
  const DoubleTapView({super.key});

  @override
  State<DoubleTapView> createState() => _DoubleTapViewState();
}

class _DoubleTapViewState extends State<DoubleTapView> {

  Color boxColor = Colors.blue;

  void changeColor() {
    setState(() {
      boxColor = boxColor == Colors.blue ? Colors.red : Colors.blue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Double Tap Demo - 6451071039"),
      ),
      body: Center(
        child: GestureDetector(
          onDoubleTap: changeColor,
          child: Container(
            width: 200,
            height: 200,
            color: boxColor,
          ),
        ),
      ),
    );
  }
}