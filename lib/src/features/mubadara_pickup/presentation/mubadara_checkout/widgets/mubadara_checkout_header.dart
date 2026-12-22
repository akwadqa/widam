import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';

/// The light-blue fade behind the top of the checkout, like the homepage.
class MubadaraCheckoutHeaderBackground extends StatelessWidget {
  const MubadaraCheckoutHeaderBackground({super.key});

  static const double height = 180;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [
            AppColors.poloBlue,
            AppColors.skyBlue,
            AppColors.paleCyanBlue,
          ],
        ),
      ),
      foregroundDecoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white.withValues(alpha: 0),
            Colors.white.withValues(alpha: 0.4),
            Colors.white,
          ],
          stops: const [0, 0.55, 1],
        ),
      ),
    );
  }
}

/// Back button and the page title, "Checkout" unless [title] is given.
class MubadaraCheckoutHeader extends StatelessWidget {
  const MubadaraCheckoutHeader({super.key, this.title, this.onBack});

  final String? title;

  /// Closes the page when `null`.
  final VoidCallback? onBack;

  static const double _buttonSize = 44;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: _buttonSize,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Text(title ?? S.of(context).checkout,
              style: AppTextStyles.heavy20.copyWith(color: AppColors.navyBlue)),
          PositionedDirectional(
            start: 0,
            child: Material(
              color: Colors.white,
              shape: const CircleBorder(),
              elevation: 3,
              shadowColor: AppColors.navyBlue.withValues(alpha: 0.25),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: onBack ?? () => context.maybePop(),
                child: const SizedBox.square(
                  dimension: _buttonSize,
                  child: Icon(Icons.arrow_back_ios_new_rounded,
                      size: 18, color: AppColors.navyBlue),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The campaign banner at the top of the Mubadara checkout.
class MubadaraCheckoutBanner extends StatelessWidget {
  const MubadaraCheckoutBanner({super.key, this.canChooseMethod = true});

  /// Whether this order can choose delivery or pickup, which the text explains.
  final bool canChooseMethod;

  static const double _iconSize = 38;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [
            AppColors.deepNavy,
            AppColors.navyBlue,
            AppColors.brightNavy
          ],
          stops: [0, 0.55, 1],
        ),
      ),
      child: Row(
        children: [
          Container(
            width: _iconSize,
            height: _iconSize,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.14),
              border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
            ),
            child: const Icon(Icons.nightlight_round,
                size: 18, color: AppColors.apricot),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(S.of(context).mubadaraOrderBannerTitle,
                    style: AppTextStyles.bold15.copyWith(color: Colors.white)),
                if (canChooseMethod) ...[
                  const SizedBox(height: 2),
                  Text(S.of(context).mubadaraOrderBannerText,
                      style: AppTextStyles.medium12
                          .copyWith(color: AppColors.paleSkyBlue, height: 1.5)),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
