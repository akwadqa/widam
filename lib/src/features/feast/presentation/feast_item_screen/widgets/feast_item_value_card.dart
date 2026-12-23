import 'package:flutter/material.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../common_widgets/app_cached_network_image.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../../../utils/amount_format.dart';
import '../../../domain/feast_options.dart';

class FeastItemValueCard extends StatelessWidget {
  const FeastItemValueCard({
    super.key,
    required this.value,
    required this.currency,
    required this.hasImage,
    required this.isSelected,
    required this.isLocked,
    required this.onTap,
  });

  final FeastOptionValue value;
  final String currency;

  /// Whether the cards of this option have photos.
  final bool hasImage;
  final bool isSelected;
  final bool isLocked;
  final VoidCallback onTap;

  static const double _lockedOpacity = 0.55;
  static const double _minHeight = 56;

  @override
  Widget build(BuildContext context) {
    final image = value.valueImage;
    return Semantics(
      button: true,
      selected: isSelected,
      enabled: !isLocked,
      child: Opacity(
        opacity: isLocked ? _lockedOpacity : 1,
        child: Material(
          color: isLocked
              ? AppColors.cloudGray
              : isSelected
                  ? AppColors.polarBlue
                  : Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: isSelected
                ? const BorderSide(color: AppColors.navyBlue, width: 2)
                : const BorderSide(color: AppColors.borderGray),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: isLocked || isSelected ? null : onTap,
            child: Stack(
              fit: StackFit.passthrough,
              children: [
                Container(
                  constraints: const BoxConstraints(minHeight: _minHeight),
                  padding: const EdgeInsets.fromLTRB(6, 6, 6, 8),
                  child: Column(
                    mainAxisAlignment: hasImage
                        ? MainAxisAlignment.start
                        : MainAxisAlignment.center,
                    spacing: 5,
                    children: [
                      if (hasImage)
                        AspectRatio(
                          aspectRatio: 1,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: ColoredBox(
                              color: AppColors.linen,
                              child: image != null
                                  ? AppCachedNetworkImage(imageUrl: image)
                                  : null,
                            ),
                          ),
                        ),
                      Text(value.valueTitle,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.bold12
                              .copyWith(color: AppColors.navyBlue)),
                      if (value.price > 0)
                        Text(
                          '+${formatShortPrice(value.price, currency, S.of(context))}',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.bold11.copyWith(
                              color: isSelected
                                  ? AppColors.navyBlue
                                  : AppColors.slateGray),
                        ),
                    ],
                  ),
                ),
                if (isLocked)
                  const PositionedDirectional(
                      top: 6, end: 6, child: _LockBadge()),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LockBadge extends StatelessWidget {
  const _LockBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 22,
      height: 22,
      decoration:
          const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
      child: const Icon(Icons.lock_outline_rounded,
          size: 12, color: AppColors.stoneGray),
    );
  }
}
