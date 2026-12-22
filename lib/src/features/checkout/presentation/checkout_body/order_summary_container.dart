import 'package:flutter/material.dart';

import '../../../../../generated/l10n.dart';
import '../../../../theme/app_colors.dart';
import '../../../../theme/app_text_styles.dart';

/// One line of [OrderSummaryContainer].
class OrderSummaryLine {
  const OrderSummaryLine(
      {required this.label, required this.value, this.valueColor});

  final String label;
  final String value;
  final Color? valueColor;
}

/// The amounts of an order over a dashed line and the total.
class OrderSummaryContainer extends StatelessWidget {
  const OrderSummaryContainer(
      {super.key, required this.lines, required this.total});

  final List<OrderSummaryLine> lines;
  final String total;

  @override
  Widget build(BuildContext context) {
    final totalStyle =
        AppTextStyles.heavy17.copyWith(color: AppColors.navyBlue);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.snowBlue,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.solitudeBlue),
      ),
      child: Column(
        children: [
          for (final line in lines) ...[
            Row(
              children: [
                Expanded(
                  child: Text(line.label,
                      style: AppTextStyles.medium14
                          .copyWith(color: AppColors.slateGray)),
                ),
                const SizedBox(width: 8),
                Text(line.value,
                    style: AppTextStyles.bold14.copyWith(
                        color: line.valueColor ?? AppColors.navyBlue)),
              ],
            ),
            const SizedBox(height: 12),
          ],
          const _DashedDivider(),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: Text(S.of(context).total, style: totalStyle)),
              Text(total, style: totalStyle),
            ],
          ),
        ],
      ),
    );
  }
}

class _DashedDivider extends StatelessWidget {
  const _DashedDivider();

  static const double _dashWidth = 4;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final dashCount = (constraints.maxWidth / (2 * _dashWidth)).floor();
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (var i = 0; i < dashCount; i++)
              const SizedBox(
                width: _dashWidth,
                height: 1.5,
                child: ColoredBox(color: AppColors.periwinkleGray),
              ),
          ],
        );
      },
    );
  }
}
