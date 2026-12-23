import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../../generated/l10n.dart';
import '../../../../routing/app_router.gr.dart';
import '../../../../theme/app_colors.dart';
import '../../../../theme/app_text_styles.dart';
import '../../../../utils/date_label.dart';
import '../../../cart/domain/cart/fulfilment/fulfilment_collector.dart';
import '../../../checkout/presentation/ordered_successfully_screen/widgets/order_details_card.dart';
import '../../../checkout/presentation/ordered_successfully_screen/widgets/order_note_card.dart';
import '../../domain/mubadara_pickup_summary.dart';

/// The pickup details of a placed Mubadara order, the ID reminder, and the
/// way to the pickup QR (the order's pickup coupon).
class MubadaraPickupConfirmation extends StatelessWidget {
  const MubadaraPickupConfirmation({super.key, required this.summary});

  final MubadaraPickupSummary summary;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final collector = summary.collector;
    final collectorType = collector?.collectorType;
    final dateFormatted = summary.dateFormatted;
    final timeFormatted = summary.timeFormatted;
    final slot = [
      if (dateFormatted != null) shortMonthLabel(dateFormatted),
      timeFormatted,
    ].nonNulls.join(' · ');
    final rows = [
      OrderDetailsRow(label: s.fulfilmentMethod, value: s.fulfilmentPickup),
      if (summary.pickupPointName case final name?)
        OrderDetailsRow(label: s.pickupLocation, value: name),
      if (slot.isNotEmpty) OrderDetailsRow(label: s.pickupSlotLabel, value: slot),
      if (collectorType != null)
        OrderDetailsRow(
          label: s.collectorLabel,
          value: switch (collectorType) {
            CollectorType.myself => s.collectorMe,
            CollectorType.someoneElse =>
              collector?.name ?? s.collectorSomeoneElse,
          },
        ),
      if (collectorType == CollectorType.someoneElse && collector?.qid != null)
        OrderDetailsRow(
            label: s.idNumberLabel, value: collector?.qid ?? '', isLtr: true),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        OrderDetailsCard(
            title: s.pickupDetailsTitle, isMubadara: true, rows: rows),
        const SizedBox(height: 12),
        OrderNoteCard(
          icon: Icons.badge_outlined,
          iconColor: AppColors.burntOrange,
          text: s.pickupConfirmNote,
          textColor: AppColors.umber,
          color: AppColors.amberTint,
          borderColor: AppColors.peach,
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 54,
          child: OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.navyBlue,
              side: const BorderSide(color: AppColors.navyBlue, width: 1.5),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
            ),
            onPressed: () => context.pushRoute(const UdhiyaCouponsScreen()),
            icon: const Icon(Icons.qr_code_2),
            label: Text(s.viewPickupQr, style: AppTextStyles.bold16),
          ),
        ),
      ],
    );
  }
}
