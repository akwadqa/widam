import 'package:flutter/material.dart';

import '../../../../../generated/l10n.dart';
import '../../../../theme/app_colors.dart';
import '../../../../theme/app_text_styles.dart';

/// A group of cart lines that are delivered or collected together.
class ItemsContainer extends StatelessWidget {
  const ItemsContainer({
    super.key,
    required this.title,
    required this.content,
    required this.subTotal,
    required this.itemsCount,
    this.timeSlotWidget,
    this.header,
    this.hasDetails = true,
  });

  final String title;
  final Widget? timeSlotWidget;
  final Widget content;
  final String subTotal;
  final int itemsCount;
  final Widget? header;

  /// Whether to show the title and subtotal around [content].
  final bool hasDetails;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final header = this.header;
    final timeSlotWidget = this.timeSlotWidget;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (header != null) ...[header, const SizedBox(height: 12)],
        if (hasDetails) ...[
          Row(
            children: [
              Expanded(
                child: Text(title,
                    style: AppTextStyles.bold15
                        .copyWith(color: AppColors.navyBlue)),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.iceBlue,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Text('$itemsCount ${itemsCount == 1 ? s.item : s.items}',
                    style: AppTextStyles.bold11
                        .copyWith(color: AppColors.navyBlue)),
              ),
            ],
          ),
          SizedBox(height: timeSlotWidget != null ? 6 : 12),
        ],
        if (timeSlotWidget != null) ...[
          timeSlotWidget,
          const SizedBox(height: 12),
        ],
        content,
        if (hasDetails) ...[
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Text(s.subTotal,
                    style: AppTextStyles.medium13
                        .copyWith(color: AppColors.slateGray)),
              ),
              Text(subTotal,
                  style:
                      AppTextStyles.bold13.copyWith(color: AppColors.navyBlue)),
            ],
          ),
        ],
      ],
    );
  }
}
