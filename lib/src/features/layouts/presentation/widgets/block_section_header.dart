import 'package:flutter/material.dart';

import '../../../../../generated/l10n.dart';
import '../../../../theme/app_colors.dart';
import '../../../../theme/app_text_styles.dart';

/// Home block header: the title over a highlight bar with a small dot, and
/// an optional "View all" button at the end.
///
/// [accentColor] colors the highlight bar; blocks pass the background color
/// of their item cards so the header matches them.
class BlockSectionHeader extends StatelessWidget {
  const BlockSectionHeader({
    super.key,
    required this.title,
    required this.accentColor,
    this.dotColor = AppColors.vividCerulean,
    this.onViewAll,
  });

  final String title;
  final Color accentColor;
  final Color dotColor;
  final VoidCallback? onViewAll;

  /// Side margin of the header, shared with the block content under it.
  static const double horizontalPadding = 16;

  @override
  Widget build(BuildContext context) {
    final onViewAll = this.onViewAll;
    return Row(
      children: [
        Expanded(
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: BlockSectionTitle(
              title: title,
              accentColor: accentColor,
              dotColor: dotColor,
            ),
          ),
        ),
        if (onViewAll != null) ...[
          const SizedBox(width: 12),
          _ViewAllButton(onTap: onViewAll),
        ],
      ],
    );
  }
}

/// Title text with the highlight bar under its lower half and a dot at its
/// top end corner.
class BlockSectionTitle extends StatelessWidget {
  const BlockSectionTitle({
    super.key,
    required this.title,
    required this.accentColor,
    this.dotColor = AppColors.vividCerulean,
  });

  final String title;
  final Color accentColor;
  final Color dotColor;

  static const double _barHeight = 12;
  static const double _barBottom = 2;
  static const double _barOverflow = 4;
  static const double _dotSize = 8;
  static const double _dotOverflow = 6;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        PositionedDirectional(
          start: -_barOverflow,
          end: -_barOverflow,
          bottom: _barBottom,
          height: _barHeight,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: accentColor,
              borderRadius: BorderRadius.circular(_barHeight / 2),
            ),
          ),
        ),
        Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.bold22.copyWith(color: AppColors.navyBlue),
        ),
        PositionedDirectional(
          top: 0,
          end: -_dotOverflow,
          child: SizedBox.square(
            dimension: _dotSize,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: dotColor,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ViewAllButton extends StatelessWidget {
  const _ViewAllButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              S.of(context).viewAll,
              style: AppTextStyles.bold12.copyWith(color: AppColors.navyBlue),
            ),
            const SizedBox(width: 4),
            const Icon(
              Icons.arrow_forward_ios_rounded,
              size: 12,
              color: AppColors.navyBlue,
            ),
          ],
        ),
      ),
    );
  }
}
