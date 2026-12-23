import 'package:flutter/material.dart';

import '../../../../../theme/app_colors.dart';

/// Colors of a "Featured Item Group" block, all derived from the background
/// color the API sends.
class FeaturedItemGroupColors {
  const FeaturedItemGroupColors._({required this.background});

  /// `has_gradient` is 0: one flat color.
  factory FeaturedItemGroupColors.flat(Color color) =>
      FeaturedItemGroupColors._(background: [color, color]);

  /// Lighter shade at the top, [color] in the middle, darker at the bottom.
  factory FeaturedItemGroupColors.shades(Color color) =>
      FeaturedItemGroupColors._(background: [
        Color.lerp(color, Colors.white, _lightShade) ?? color,
        color,
        Color.lerp(color, Colors.black, _darkShade) ?? color,
      ]);

  /// [color] at the top, the light green of the design at the bottom.
  factory FeaturedItemGroupColors.toGreen(Color color) =>
      FeaturedItemGroupColors._(background: [color, AppColors.teaGreen]);

  static const double _lightShade = 0.55;
  static const double _darkShade = 0.22;

  /// From top to bottom.
  final List<Color> background;

  Gradient get gradient => LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: background,
      );

  Color get title => _readableOn(background.first);

  Color get viewAllBackground =>
      Colors.white.withValues(alpha: title == Colors.white ? 0.15 : 0.55);

  Color get activeDot => _readableOn(background.last);

  Color get inactiveDot => activeDot.withValues(alpha: 0.3);

  /// White or navy, whichever contrasts more with [color].
  static Color _readableOn(Color color) =>
      _contrast(Colors.white, color) > _contrast(AppColors.navyBlue, color)
          ? Colors.white
          : AppColors.navyBlue;

  static double _contrast(Color a, Color b) {
    final first = a.computeLuminance() + 0.05;
    final second = b.computeLuminance() + 0.05;
    return first > second ? first / second : second / first;
  }
}
