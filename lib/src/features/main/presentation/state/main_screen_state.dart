import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../screen/main_screen.dart';

abstract class MainScreenState extends State<MainScreen> {
  void onDestinationSelected(int index) {
    if (index == widget.navigationShell.currentIndex) {
      return;
    }
    HapticFeedback.lightImpact();
    widget.navigationShell.goBranch(index);
  }
}
