import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  static const seed = Color(0xFF1B7A32);
  static const amber = Color(0xFFD9342B);
  static const danger = Color(0xFFC2362B);
  static const success = Color(0xFF2E8B57);
  static const warning = Color(0xFFD98A00);

  static Color classif(String key) => switch (key) {
    'damnificado' => danger,
    'afectado' => warning,
    _ => success,
  };
}
