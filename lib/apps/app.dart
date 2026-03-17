import 'package:flutter/material.dart';
import '../views/tap_demo_view.dart';
import '../views/double_tap_view.dart';
import '../views/long_press_view.dart';
import '../views/tap_counter_view.dart';
import '../views/pointer_event_view.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    int caseNumber = 1;

    Widget home;

    switch (caseNumber) {
      case 1:
        home = const TapDemoView();
        break;
      case 2:
        home = const DoubleTapView();
        break;
      case 3:
        home = const LongPressView();
        break;
      case 4:
        home = const TapCounterView();
        break;
      case 5:
        home = const PointerEventView();
        break;
      default:
        home = const TapDemoView();
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: home,
    );
  }
}