import 'package:flutter/material.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../widgets/block_section_header.dart';
import '../utils/featured_item_group_colors.dart';

/// Colored card of a "Featured Item Group" block with its title and "View
/// all" button.
class FeaturedItemGroupFrame extends StatelessWidget {
  const FeaturedItemGroupFrame({
    super.key,
    required this.title,
    required this.colors,
    required this.onViewAll,
    required this.child,
  });

  final String? title;
  final FeaturedItemGroupColors colors;
  final VoidCallback? onViewAll;
  final Widget child;

  static const double _radius = 40;

  @override
  Widget build(BuildContext context) {
    final onViewAll = this.onViewAll;
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        gradient: colors.gradient,
        borderRadius: BorderRadius.circular(_radius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (title != null || onViewAll != null) ...[
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: BlockSectionHeader.horizontalPadding),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title ?? '',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.bold18.copyWith(color: colors.title),
                    ),
                  ),
                  if (onViewAll != null) ...[
                    const SizedBox(width: 12),
                    _ViewAllButton(colors: colors, onTap: onViewAll),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 14),
          ],
          child,
        ],
      ),
    );
  }
}

class _ViewAllButton extends StatelessWidget {
  const _ViewAllButton({required this.colors, required this.onTap});

  final FeaturedItemGroupColors colors;
  final VoidCallback onTap;

  static const double _radius = 16;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: colors.viewAllBackground,
      borderRadius: BorderRadius.circular(_radius),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                S.of(context).viewAll,
                style: AppTextStyles.bold13.copyWith(color: colors.title),
              ),
              const SizedBox(width: 4),
              Icon(Icons.arrow_forward_ios_rounded,
                  size: 12, color: colors.title),
            ],
          ),
        ),
      ),
    );
  }
}
