import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../domain/block.dart';
import '../utils/mubadara_block_dimensions.dart';

/// Rounded blue card around the Mubadara items: header on top, [child]
/// (the items list) in the middle and the booking deadline at the bottom.
///
/// Shows the block's `background_image` (sent in the request language) over
/// a blue gradient, which stays visible while the image loads, when it fails
/// or when the block has none.
class MubadaraBlockFrame extends StatelessWidget {
  const MubadaraBlockFrame({
    super.key,
    required this.block,
    required this.child,
  });

  final Block block;
  final Widget child;

  static const double _radius = 28;
  static const double _verticalPadding = 20;
  static const EdgeInsets _margin =
      EdgeInsets.symmetric(horizontal: 16, vertical: 8);
  static const EdgeInsets _contentPadding = EdgeInsets.symmetric(
      horizontal: MubadaraBlockDimensions.horizontalPadding);

  @override
  Widget build(BuildContext context) {
    final backgroundImage = block.backgroundImage;
    final hasBackgroundImage =
        backgroundImage != null && backgroundImage.isNotEmpty;
    final title = block.showTitle == 1 ? block.title : null;

    return Padding(
      padding: _margin,
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(_radius),
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.navyBlue, AppColors.royalBlue],
          ),
          image: hasBackgroundImage
              ? DecorationImage(
                  image: CachedNetworkImageProvider(backgroundImage),
                  fit: BoxFit.cover,
                  // A failed image keeps the gradient under it.
                  onError: (_, __) {},
                )
              : null,
        ),
        padding: const EdgeInsets.symmetric(vertical: _verticalPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: _contentPadding,
              child: _MubadaraBlockHeader(title: title),
            ),
            const SizedBox(height: 16),
            child,
            const SizedBox(height: 14),
            const Padding(
              padding: _contentPadding,
              child: _MubadaraBlockFooter(),
            ),
          ],
        ),
      ),
    );
  }
}

class _MubadaraBlockHeader extends StatelessWidget {
  const _MubadaraBlockHeader({required this.title});

  final String? title;

  @override
  Widget build(BuildContext context) {
    final title = this.title;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // TODO(mubadara): mock badge, the API has no badge text for the block.
        _MubadaraBlockBadge(text: S.of(context).mubadaraMockBadge),
        if (title != null) ...[
          const SizedBox(height: 10),
          Text(
            title,
            style: AppTextStyles.bold22.copyWith(color: Colors.white),
          ),
        ],
        const SizedBox(height: 4),
        // TODO(mubadara): mock subtitle, the API has no subtitle for the block.
        Text(
          S.of(context).mubadaraMockSubtitle,
          style: AppTextStyles.medium13.copyWith(color: AppColors.paleCyanBlue),
        ),
      ],
    );
  }
}

class _MubadaraBlockBadge extends StatelessWidget {
  const _MubadaraBlockBadge({required this.text});

  final String text;

  static const double _dotSize = 7;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: _dotSize,
            height: _dotSize,
            decoration: const BoxDecoration(
              color: AppColors.yellowGreen,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          Text(text, style: AppTextStyles.medium12.copyWith(color: Colors.white)),
        ],
      ),
    );
  }
}

class _MubadaraBlockFooter extends StatelessWidget {
  const _MubadaraBlockFooter();

  @override
  Widget build(BuildContext context) {
    final color = Colors.white.withValues(alpha: 0.85);
    return Row(
      children: [
        Icon(Icons.access_time_rounded, size: 16, color: color),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            // TODO(mubadara): mock deadline, the API has no booking end date.
            S.of(context).mubadaraBookingAvailableUntil(
                S.of(context).mubadaraMockBookingDeadline),
            style: AppTextStyles.medium12.copyWith(color: color),
          ),
        ),
      ],
    );
  }
}
