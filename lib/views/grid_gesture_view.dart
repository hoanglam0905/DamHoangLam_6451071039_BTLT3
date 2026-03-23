import 'package:flutter/material.dart';

class GridGestureView extends StatefulWidget {
  const GridGestureView({super.key});

  @override
  State<GridGestureView> createState() => _GridGestureViewState();
}

class _GridGestureViewState extends State<GridGestureView> {

  List<bool> selected = List.generate(9, (_) => false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Grid Gesture - 6451071039"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: GridView.builder(
          itemCount: 9,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                setState(() {
                  selected[index] = !selected[index];
                });
              },
              child: Container(
                color: selected[index] ? Colors.blue : Colors.grey,
              ),
            );
          },
        ),
      ),
    );
  }
}