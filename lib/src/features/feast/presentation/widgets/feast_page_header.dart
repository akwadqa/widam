import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../theme/app_colors.dart';
import '../../../../theme/app_text_styles.dart';

/// The white bar at the top of the feast pages: back button, title and
/// subtitle.
class FeastPageHeader extends StatelessWidget {
  const FeastPageHeader({super.key, required this.title, this.subtitle});

  final String title;
  final String? subtitle;

  static const double _buttonSize = 40;

  @override
  Widget build(BuildContext context) {
    final subtitle = this.subtitle;
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: AppColors.solitudeBlue)),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: Row(
            children: [
              Material(
                color: AppColors.polarBlue,
                borderRadius: BorderRadius.circular(12),
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => context.maybePop(),
                  child: SizedBox.square(
                    dimension: _buttonSize,
                    child: Icon(
                      Icons.arrow_back_ios_new_rounded,
                      size: 18,
                      color: AppColors.navyBlue,
                      semanticLabel:
                          MaterialLocalizations.of(context).backButtonTooltip,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: AppTextStyles.bold17
                            .copyWith(color: AppColors.navyBlue)),
                    if (subtitle != null)
                      Text(subtitle,
                          style: AppTextStyles.medium12
                              .copyWith(color: AppColors.slateGray)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
