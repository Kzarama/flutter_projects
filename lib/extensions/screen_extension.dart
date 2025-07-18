import 'package:flutter/material.dart';

extension ScreenUtilsExtension on BuildContext {
  Size get screenSize {
    final mediaQuery = findAncestorWidgetOfExactType<MediaQuery>();
    return mediaQuery!.data.size;
  }
}
