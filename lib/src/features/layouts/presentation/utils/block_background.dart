import 'package:flutter/material.dart';

/// Background of a block or of its cards: the flat [color], or, when the
/// block has `has_gradient`, the same color fading out from top to bottom.
BoxDecoration blockBackground(
  Color color, {
  required bool hasGradient,
  BorderRadiusGeometry? borderRadius,
  BoxBorder? border,
}) {
  return BoxDecoration(
    color: hasGradient ? null : color,
    gradient: hasGradient
        ? LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [color, color.withValues(alpha: 0)],
          )
        : null,
    borderRadius: borderRadius,
    border: border,
  );
}
