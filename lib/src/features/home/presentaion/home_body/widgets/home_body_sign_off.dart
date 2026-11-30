import 'package:flutter/material.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import 'home_body_sign_off_heart.dart';

/// Closing text at the end of the home page ("Prepared with care every day,
/// the Widam way!") with the animated heart after the last line.
class HomeBodySignOff extends StatelessWidget {
  const HomeBodySignOff({super.key});

  static const EdgeInsets _padding = EdgeInsets.fromLTRB(20, 20, 20, 32);
  static const double _linesSpacing = 2;
  static const double _heartSpacing = 10;
  static final TextStyle _style =
      AppTextStyles.heavy32.copyWith(height: 1.25, color: AppColors.periwinkleGray);

  @override
  Widget build(BuildContext context) {
    final strings = S.of(context);
    return Padding(
      padding: _padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(strings.homeSignOffFirstLine, style: _style),
          const SizedBox(height: _linesSpacing),
          Text(strings.homeSignOffSecondLine, style: _style),
          const SizedBox(height: _linesSpacing),
          Row(
            children: [
              Flexible(child: Text(strings.homeSignOffThirdLine, style: _style)),
              const SizedBox(width: _heartSpacing),
              const HomeBodySignOffHeart(),
            ],
          ),
        ],
      ),
    );
  }
}
