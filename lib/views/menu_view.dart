import 'package:flutter/material.dart';

// import tất cả view
import 'tap_demo_view.dart';
import 'double_tap_view.dart';
import 'long_press_view.dart';
import 'tap_counter_view.dart';
import 'pointer_event_view.dart';
import 'drag_circle_view.dart';
import 'custom_slider_view.dart';
import 'grid_gesture_view.dart';
import 'swipe_image_view.dart';
import 'dismiss_item_view.dart';

class MenuView extends StatelessWidget {
  const MenuView({super.key});

  @override
  Widget build(BuildContext context) {

    final List<Map<String, dynamic>> menus = [
      {"title": "1. Tap Demo", "page": const TapDemoView()},
      {"title": "2. Double Tap", "page": const DoubleTapView()},
      {"title": "3. Long Press", "page": const LongPressView()},
      {"title": "4. Tap Counter", "page": const TapCounterView()},
      {"title": "5. Pointer Event", "page": const PointerEventView()},
      {"title": "6. Drag Circle", "page": const DragCircleView()},
      {"title": "7. Custom Slider", "page": const CustomSliderView()},
      {"title": "8. Grid Gesture", "page": const GridGestureView()},
      {"title": "9. Swipe Image", "page": const SwipeImageView()},
      {"title": "10. Dismiss Item", "page": const DismissItemView()},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("BTLTB3 MENU"),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: menus.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              title: Text(menus[index]["title"]),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => menus[index]["page"],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}