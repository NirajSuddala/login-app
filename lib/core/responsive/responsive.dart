import 'package:flutter/material.dart';

class Responsive {
  final BuildContext context;
  Responsive(this.context);

  /// Returns the screen width.
  double get width => MediaQuery.of(context).size.width;

  /// Returns the screen height.
  double get height => MediaQuery.of(context).size.height;

  /// Determines if the device is mobile.
  bool get isMobile => width < 600;

  /// Determines if the device is a tablet.
  bool get isTablet => width >= 600 && width < 1100;

  /// Determines if the device is a desktop.
  bool get isDesktop => width >= 1100;

  /// Returns width as a percentage of the total screen width.
  double wp(double percentage) => width * percentage / 100;

  /// Returns height as a percentage of the total screen height.
  double hp(double percentage) => height * percentage / 100;
}
