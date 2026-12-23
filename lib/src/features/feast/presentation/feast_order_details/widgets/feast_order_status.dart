import 'package:flutter/material.dart';

import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../../sales_orders/domain/sales_order/sales_order_status.dart';

class FeastOrderStatus extends StatelessWidget {
  const FeastOrderStatus({super.key, required this.status});

  /// As the API sends it.
  final String status;

  @override
  Widget build(BuildContext context) {
    final isDelivered = status == SalesOrderStatus.delivered.apiValue;
    return Container(
      height: 26,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: isDelivered ? AppColors.honeydew : AppColors.solitudeBlue,
        borderRadius: BorderRadius.circular(13),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            status,
            style: AppTextStyles.bold12.copyWith(
                height: 1,
                color: isDelivered ? AppColors.fernGreen : AppColors.navyBlue),
          ),
        ],
      ),
    );
  }
}
