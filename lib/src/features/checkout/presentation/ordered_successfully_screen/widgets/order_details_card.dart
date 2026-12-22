import 'package:flutter/material.dart';

import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../../cart/presentation/cart_body/widgets/mubadara_tag.dart';

/// One line of [OrderDetailsCard].
class OrderDetailsRow {
  const OrderDetailsRow(
      {required this.label, required this.value, this.isLtr = false});

  final String label;
  final String value;

  /// For numbers that read left to right, such as an ID.
  final bool isLtr;
}

/// The details of a placed order: a light-blue title over labelled values.
class OrderDetailsCard extends StatelessWidget {
  const OrderDetailsCard({
    super.key,
    required this.title,
    required this.rows,
    this.isMubadara = false,
  });

  final String title;
  final List<OrderDetailsRow> rows;
  final bool isMubadara;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.solitudeBlue),
        boxShadow: [
          BoxShadow(
            color: AppColors.navyBlue.withValues(alpha: 0.05),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            color: AppColors.frostBlue,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              children: [
                if (isMubadara) ...[
                  const MubadaraTag(),
                  const SizedBox(width: 8),
                ],
                Expanded(
                  child: Text(title,
                      style: AppTextStyles.bold13
                          .copyWith(color: AppColors.navyBlue)),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            child: Column(
              children: [
                for (final (index, row) in rows.indexed)
                  _RowView(row: row, hasDivider: index < rows.length - 1),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RowView extends StatelessWidget {
  const _RowView({required this.row, required this.hasDivider});

  final OrderDetailsRow row;
  final bool hasDivider;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 46),
      padding: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        border: hasDivider
            ? const Border(bottom: BorderSide(color: AppColors.segmentBlue))
            : null,
      ),
      child: Row(
        children: [
          Text(row.label,
              style:
                  AppTextStyles.medium14.copyWith(color: AppColors.slateGray)),
          const SizedBox(width: 12),
          Expanded(
            child: Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Text(
                row.value,
                textAlign: row.isLtr ? null : TextAlign.end,
                textDirection: row.isLtr ? TextDirection.ltr : null,
                style: AppTextStyles.bold14.copyWith(
                    color: AppColors.navyBlue,
                    letterSpacing: row.isLtr ? 1 : null),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
