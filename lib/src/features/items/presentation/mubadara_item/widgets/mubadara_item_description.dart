import 'package:flutter/material.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';

/// The description, cut after three lines until the customer expands it.
class MubadaraItemDescription extends StatefulWidget {
  const MubadaraItemDescription({super.key, required this.text});

  final String text;

  @override
  State<MubadaraItemDescription> createState() =>
      _MubadaraItemDescriptionState();
}

class _MubadaraItemDescriptionState extends State<MubadaraItemDescription> {
  static const int _collapsedLines = 3;
  static const double _fadeHeight = 30;

  bool _isExpanded = false;

  bool _overflows(BuildContext context, TextStyle style, double maxWidth) {
    final painter = TextPainter(
      text: TextSpan(text: widget.text, style: style),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
      maxLines: _collapsedLines,
    )..layout(maxWidth: maxWidth);
    final overflows = painter.didExceedMaxLines;
    painter.dispose();
    return overflows;
  }

  @override
  Widget build(BuildContext context) {
    final style = DefaultTextStyle.of(context).style.merge(AppTextStyles.medium14
        .copyWith(color: AppColors.inkBlue, height: 22 / 14));
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.solitudeBlue),
        boxShadow: [
          BoxShadow(
            color: AppColors.navyBlue.withValues(alpha: 0.05),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final overflows = _overflows(context, style, constraints.maxWidth);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(S.of(context).description,
                  style:
                      AppTextStyles.bold17.copyWith(color: AppColors.navyBlue)),
              const SizedBox(height: 10),
              Stack(
                children: [
                  Text(widget.text,
                      style: style,
                      maxLines: _isExpanded ? null : _collapsedLines),
                  if (overflows && !_isExpanded)
                    const Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      height: _fadeHeight,
                      child: _Fade(),
                    ),
                ],
              ),
              if (overflows) ...[
                const SizedBox(height: 10),
                TextButton(
                  onPressed: () => setState(() => _isExpanded = !_isExpanded),
                  style: TextButton.styleFrom(
                    backgroundColor: AppColors.iceBlue,
                    foregroundColor: AppColors.navyBlue,
                    minimumSize: const Size(0, 36),
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    shape: const StadiumBorder(),
                  ),
                  child: Text(
                    _isExpanded ? S.of(context).readLess : S.of(context).readMore,
                    style:
                        AppTextStyles.bold13.copyWith(color: AppColors.navyBlue),
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _Fade extends StatelessWidget {
  const _Fade();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.white.withValues(alpha: 0), Colors.white],
          stops: const [0, 0.9],
        ),
      ),
    );
  }
}
