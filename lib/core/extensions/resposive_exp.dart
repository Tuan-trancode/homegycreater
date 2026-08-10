import 'package:flutter/material.dart';

extension ResposiveExp on BuildContext {
  double get screenHeight => MediaQuery.of(this).size.height;
  double get screenWidth => MediaQuery.of(this).size.width;

  // Ti le ma hinh 430x932
  double get h {
    double h = screenHeight;
    double w = screenWidth;
    if (w > h) h = screenWidth;
    return h / 932;
  }

  double get w {
    double h = screenHeight;
    double w = screenWidth;
    if (w > h) {
      if (w > h) w = screenHeight;
    }
    return w / 430;
  }
}
