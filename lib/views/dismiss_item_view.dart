import 'package:flutter/material.dart';

class DismissItemView extends StatefulWidget {
  const DismissItemView({super.key});

  @override
  State<DismissItemView> createState() => _DismissItemViewState();
}

class _DismissItemViewState extends State<DismissItemView> {

  List<String> items = [
    "Item 1",
    "Item 2",
    "Item 3",
    "Item 4",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dismiss Item - 6451071039"),
      ),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];

          return Dismissible(
            key: Key(item),

            direction: DismissDirection.endToStart,

            onDismissed: (direction) {
              setState(() {
                items.removeAt(index);
              });

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("$item deleted")),
              );
            },

            background: Container(
              color: Colors.red,
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 20),
              child: const Icon(Icons.delete, color: Colors.white),
            ),

            child: ListTile(
              title: Text(item),
            ),
          );
        },
      ),
    );
  }
}