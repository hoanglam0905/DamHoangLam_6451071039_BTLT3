import 'package:flutter/material.dart';

class CustomSliderView extends StatefulWidget {
  const CustomSliderView({super.key});

  @override
  State<CustomSliderView> createState() => _CustomSliderViewState();
}

class _CustomSliderViewState extends State<CustomSliderView> {

  double position = 0;
  double maxWidth = 300;
  double value = 0;

  final double knobSize = 20;

  void updatePosition(DragUpdateDetails details) {
    setState(() {
      position += details.delta.dx;

      if (position < 0) position = 0;
      if (position > maxWidth - knobSize) {
        position = maxWidth - knobSize;
      }

      value = (position / (maxWidth - knobSize)) * 100;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Custom Slider - 6451071039"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text("Value: ${value.toInt()}"),

            const SizedBox(height: 40),

            // 🟢 số 0 và 100
            SizedBox(
              width: maxWidth,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text("0"),
                  Text("100"),
                ],
              ),
            ),

            const SizedBox(height: 10),

            Stack(
              children: [

                // thanh
                Container(
                  width: maxWidth,
                  height: 4,
                  color: Colors.grey,
                ),

                // nút
                Positioned(
                  left: position,
                  top: -8, // 👉 căn giữa
                  child: GestureDetector(
                    onPanUpdate: updatePosition,
                    child: Container(
                      width: knobSize,
                      height: knobSize,
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                )

              ],
            )

          ],
        ),
      ),
    );
  }
}