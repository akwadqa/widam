import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../generated/l10n.dart';
import '../../../../common_widgets/app_stacked_loading_indicator.dart';
import '../../../../theme/app_colors.dart';
import '../../../../theme/app_text_styles.dart';
import '../../../../utils/amount_format.dart';
import '../../../cart/application/cart_service.dart';
import '../../../cart/domain/cart/delivery_type.dart';
import '../../../cart/presentation/cart_body/switch_container.dart';
import '../../../cart/presentation/cart_body/widgets/cart_slot_line.dart';
import '../../../mubadara_pickup/presentation/mubadara_checkout/widgets/mubadara_checkout_summary.dart';
import 'delivery_type_x.dart';

/// One group of the order being reviewed: how it arrives, and its lines.
class DeliveryContainer extends StatelessWidget {
  const DeliveryContainer({
    super.key,
    required this.deliveryType,
    required this.currency,
    required this.isMubadara,
    required this.isOnlyGroup,
  });

  final DeliveryType deliveryType;
  final String currency;
  final bool isMubadara;

  /// Whether the order has no other group, so its lines need no title.
  final bool isOnlyGroup;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isPickup = deliveryType.isPickup;
    final isExpress = deliveryType.isExpress;
    final date = deliveryType.deliveryDate;
    final slot = deliveryType.timeSlot;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (isExpress || (isPickup && !deliveryType.isUdhiya)) ...[
          _MethodSwitch(isExpress: isExpress),
          const SizedBox(height: 12),
        ],
        if (!isOnlyGroup || isPickup || isExpress) ...[
          Text(deliveryType.deliveryMethodTitle,
              style: AppTextStyles.bold15.copyWith(color: AppColors.navyBlue)),
          if (date != null && slot != null) ...[
            const SizedBox(height: 4),
            CartSlotLine(
                text:
                    '${date.dateFormatted.split(', ').last}، ${slot.timeFormatted}'),
          ],
          if (!isPickup) ...[
            const SizedBox(height: 4),
            Text(
              '${s.deliveryFee}: ${formatPrice(deliveryType.deliveryCharges, currency, s)}',
              style:
                  AppTextStyles.medium12.copyWith(color: AppColors.slateGray),
            ),
          ],
          const SizedBox(height: 10),
        ],
        for (final (index, item) in deliveryType.websiteItems.indexed)
          Padding(
            padding: EdgeInsets.only(top: index == 0 ? 0 : 8),
            child: MubadaraCheckoutReviewItem(
                item: item, currency: currency, isMubadara: isMubadara),
          ),
      ],
    );
  }
}

/// Offers pickup for an express group, and express for a pickup group.
class _MethodSwitch extends ConsumerWidget {
  const _MethodSwitch({required this.isExpress});

  final bool isExpress;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = S.of(context);
    return AppStackedLoadingIndicator(
      isLoading: ref.watch(updateCartProvider).isLoading,
      child: SwitchContainer(
        title: isExpress ? s.pickup : s.express,
        description: isExpress ? s.pickupDescription : s.expressDescription,
        onPressed: () => ref
            .read(updateCartProvider.notifier)
            .updateCart(express: !isExpress, expressPickup: isExpress),
      ),
    );
  }
}
