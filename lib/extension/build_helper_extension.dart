import 'package:flutter/material.dart';

extension BuildHelperExtension on BuildContext {
  ThemeData get themes => Theme.of(this);
  MediaQueryData get md => MediaQuery.of(this);
}
