import 'package:flutter/material.dart';

import 'app_theme_extension.dart';

/// Short-hands for reading the theme inside `build`.
///
/// ```dart
/// Text('Hi', style: context.text.titleMedium);
/// Container(color: context.colors.primaryContainer);
/// Text('₹250', style: TextStyle(color: context.semantic.positive));
/// ```
extension ThemeContext on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get text => Theme.of(this).textTheme;
  AppSemanticColors get semantic =>
      Theme.of(this).extension<AppSemanticColors>()!;
  bool get isDark => Theme.of(this).brightness == Brightness.dark;
}
