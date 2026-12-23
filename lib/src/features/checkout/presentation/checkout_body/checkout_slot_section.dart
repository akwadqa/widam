import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../generated/l10n.dart';
import '../../../../common_widgets/app_stacked_loading_indicator.dart';
import '../../../cart/application/cart_service.dart';
import '../../../cart/domain/cart/delivery_type.dart';
import '../../../mubadara_pickup/presentation/mubadara_checkout/widgets/mubadara_checkout_delivery_slots.dart';
import '../../../mubadara_pickup/presentation/mubadara_checkout/widgets/mubadara_checkout_section.dart';
import 'delivery_type_x.dart';

/// The delivery or pickup slot of one group of the order.
class CheckoutSlotSection extends ConsumerStatefulWidget {
  const CheckoutSlotSection({
    super.key,
    required this.deliveryType,
    required this.hasGroupTitle,
  });

  final DeliveryType deliveryType;

  /// Whether to name the group, when the order has several.
  final bool hasGroupTitle;

  @override
  ConsumerState<CheckoutSlotSection> createState() =>
      _CheckoutSlotSectionState();
}

class _CheckoutSlotSectionState extends ConsumerState<CheckoutSlotSection> {
  String? _pickedDate;

  @override
  Widget build(BuildContext context) {
    final deliveryType = widget.deliveryType;
    final s = S.of(context);
    return MubadaraCheckoutSection(
      title: deliveryType.isPickup || deliveryType.isUdhiya
          ? s.pickupTimeTitle
          : s.deliveryTime,
      subtitle: widget.hasGroupTitle ? deliveryType.deliveryMethodTitle : null,
      isRequired: true,
      child: AppStackedLoadingIndicator(
        isLoading: ref.watch(updateCartProvider).isLoading,
        child: MubadaraCheckoutDeliverySlots(
          deliveryType: deliveryType,
          pickedDate: _pickedDate,
          // A feast has its kitchen's own slots only.
          canUseOtherMethod: !deliveryType.isFeast,
          onDateTap: (date) => setState(() => _pickedDate = date),
          onSlotSelected: (date, timeSlotId) =>
              ref.read(updateCartProvider.notifier).updateCart(
                    pickupPointId: deliveryType.slotPickupPointId,
                    timeSlot: timeSlotId,
                    deliveryDate: date,
                  ),
        ),
      ),
    );
  }
}
