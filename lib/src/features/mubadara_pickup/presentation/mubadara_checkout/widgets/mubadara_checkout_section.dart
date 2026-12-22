import 'package:flutter/material.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';

/// A titled block of the Mubadara checkout, with an optional "Required" tag,
/// subtitle and trailing action.
class MubadaraCheckoutSection extends StatelessWidget {
  const MubadaraCheckoutSection({
    super.key,
    required this.title,
    required this.child,
    this.subtitle,
    this.isRequired = false,
    this.trailing,
  });

  final String title;
  final String? subtitle;
  final bool isRequired;
  final Widget? trailing;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final subtitle = this.subtitle;
    final trailing = this.trailing;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: AppTextStyles.bold17
                          .copyWith(color: AppColors.navyBlue)),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(subtitle,
                        style: AppTextStyles.medium12
                            .copyWith(color: AppColors.slateGray)),
                  ],
                ],
              ),
            ),
            if (trailing != null) trailing,
            if (isRequired) const MubadaraCheckoutRequiredTag(),
          ],
        ),
        const SizedBox(height: 12),
        child,
      ],
    );
  }
}

class MubadaraCheckoutRequiredTag extends StatelessWidget {
  const MubadaraCheckoutRequiredTag({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 22,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.lightRose,
        borderRadius: BorderRadius.circular(11),
      ),
      child: Text(S.of(context).required,
          style: AppTextStyles.bold11.copyWith(color: AppColors.crimson)),
    );
  }
}

/// The light-blue pill button used for "Change" actions.
class MubadaraCheckoutPillButton extends StatelessWidget {
  const MubadaraCheckoutPillButton(
      {super.key, required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.iceBlue,
      borderRadius: BorderRadius.circular(15),
      child: InkWell(
        borderRadius: BorderRadius.circular(15),
        onTap: onPressed,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: Text(label,
              style: AppTextStyles.bold12.copyWith(color: AppColors.navyBlue)),
        ),
      ),
    );
  }
}

/// A rounded white card with a soft blue border, used for addresses, items
/// and info blocks.
class MubadaraCheckoutCard extends StatelessWidget {
  const MubadaraCheckoutCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(12),
    this.color = Colors.white,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.solitudeBlue),
      ),
      child: child,
    );
  }
}
