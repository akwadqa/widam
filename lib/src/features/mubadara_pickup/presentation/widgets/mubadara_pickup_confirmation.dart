import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../../generated/l10n.dart';
import '../../../../routing/app_router.gr.dart';
import '../../../../theme/app_colors.dart';
import '../../../../theme/app_text_styles.dart';
import '../../../cart/domain/cart/fulfilment/fulfilment_collector.dart';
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
    final slot = [dateFormatted, timeFormatted].nonNulls.join(' · ');
    final rows = <(String, String, bool)>[
      (s.fulfilmentMethod, s.fulfilmentPickup, false),
      if (summary.pickupPointName case final name?) (s.pickupLocation, name, false),
      if (slot.isNotEmpty) (s.pickupSlotLabel, slot, false),
      if (collectorType != null)
        (
          s.collectorLabel,
          switch (collectorType) {
            CollectorType.myself => s.collectorMe,
            CollectorType.someoneElse => collector?.name ?? s.collectorSomeoneElse,
          },
          false,
        ),
      if (collectorType == CollectorType.someoneElse && collector?.qid != null)
        (s.idNumberLabel, collector?.qid ?? '', true),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.solitudeBlue),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                color: AppColors.snowBlue,
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                child: Row(
                  children: [
                    Container(
                      height: 20,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.navyBlue,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(s.mubadaraTag,
                          style: AppTextStyles.bold10
                              .copyWith(color: Colors.white)),
                    ),
                    const SizedBox(width: 8),
                    Text(s.pickupDetailsTitle,
                        style: AppTextStyles.bold13
                            .copyWith(color: AppColors.navyBlue)),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                child: Column(
                  children: [
                    for (final (index, row) in rows.indexed)
                      _DetailRow(
                        label: row.$1,
                        value: row.$2,
                        isLtr: row.$3,
                        showDivider: index < rows.length - 1,
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.amberTint,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.badge_outlined,
                  size: 18, color: AppColors.burntOrange),
              const SizedBox(width: 10),
              Expanded(
                child: Text(s.pickupConfirmNote,
                    style: AppTextStyles.medium13
                        .copyWith(color: AppColors.burntOrange, height: 1.6)),
              ),
            ],
          ),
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

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.label,
    required this.value,
    required this.isLtr,
    required this.showDivider,
  });

  final String label;
  final String value;
  final bool isLtr;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 46),
      decoration: BoxDecoration(
        border: showDivider
            ? const Border(bottom: BorderSide(color: AppColors.segmentBlue))
            : null,
      ),
      child: Row(
        children: [
          Text(label,
              style: AppTextStyles.medium13.copyWith(color: AppColors.slateGray)),
          const SizedBox(width: 12),
          Expanded(
            child: Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Text(
                value,
                textAlign: isLtr ? null : TextAlign.end,
                textDirection: isLtr ? TextDirection.ltr : null,
                style: AppTextStyles.bold14.copyWith(
                    color: AppColors.navyBlue,
                    letterSpacing: isLtr ? 1 : null),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
