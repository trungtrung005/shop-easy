import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF173F35);
  static const Color primaryLight = Color(0xFFDCEAE5);
  static const Color primaryDark = Color(0xFF102E27);
  static const Color secondary = Color(0xFFD6F36A);
  static const Color secondarySoft = Color(0xFFF2F7D8);
  static const Color success = Color(0xFF16A34A); // Còn hàng
  static const Color successSoft = Color(0xFFDCFCE7);
  static const Color error = Color(0xFFDC2626); // Hết hàng, lỗi
  static const Color errorSoft = Color(0xFFFEE2E2);
  static const Color warning = Color(0xFFF59E0B);
  static const Color background = Color(0xFFF7F5EF);
  static const Color surface = Color(0xFFFFFFFF); // Nền card, dialog
  static const Color surfaceAlt = Color(0xFFF1F0E9);
  static const Color textPrimary = Color(0xFF1F2925);
  static const Color textSecondary = Color(0xFF66736D);
  static const Color divider = Color(0xFFE1E6E0);
  static const Color muted = Color(0xFF96A19A);
  static const Color accent = Color(0xFF4B7059);
  static const Color accentSoft = Color(0xFFE4EEE5);
  AppColors._(); // Constructor private, ngăn tạo instance
}

@immutable
class AppSemanticColors extends ThemeExtension<AppSemanticColors> {
  const AppSemanticColors({
    required this.imageFrame,
    required this.productPlaceholder,
    required this.controlSurface,
    required this.controlBorder,
  });

  final Color imageFrame;
  final Color productPlaceholder;
  final Color controlSurface;
  final Color controlBorder;

  const AppSemanticColors.light()
      : imageFrame = const Color(0xFFF1F0E9),
        productPlaceholder = const Color(0xFFE8E9E0),
        controlSurface = const Color(0xFFF1F0E9),
        controlBorder = const Color(0xFFE1E6E0);

  const AppSemanticColors.dark()
      : imageFrame = const Color(0xFF26312A),
        productPlaceholder = const Color(0xFF303B34),
        controlSurface = const Color(0xFF242F28),
        controlBorder = const Color(0xFF46554B);

  @override
  AppSemanticColors copyWith({
    Color? imageFrame,
    Color? productPlaceholder,
    Color? controlSurface,
    Color? controlBorder,
  }) {
    return AppSemanticColors(
      imageFrame: imageFrame ?? this.imageFrame,
      productPlaceholder: productPlaceholder ?? this.productPlaceholder,
      controlSurface: controlSurface ?? this.controlSurface,
      controlBorder: controlBorder ?? this.controlBorder,
    );
  }

  @override
  AppSemanticColors lerp(ThemeExtension<AppSemanticColors>? other, double t) {
    if (other is! AppSemanticColors) return this;
    return AppSemanticColors(
      imageFrame: Color.lerp(imageFrame, other.imageFrame, t)!,
      productPlaceholder:
          Color.lerp(productPlaceholder, other.productPlaceholder, t)!,
      controlSurface: Color.lerp(controlSurface, other.controlSurface, t)!,
      controlBorder: Color.lerp(controlBorder, other.controlBorder, t)!,
    );
  }
}
