import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../../../utils/utils.dart';
import '../../../../addresses/domain/address/address.dart';
import '../../../../addresses/presentation/addresses/addresses_selector/addresses_selector.dart';
import '../../../../cart/domain/cart/cart.dart';
import '../../../../cart/domain/cart/cart_content.dart';
import '../../../../cart/domain/cart/delivery_type.dart';
import '../mubadara_checkout_controller.dart';
import 'mubadara_checkout_address_card.dart';
import 'mubadara_checkout_delivery_slots.dart';
import 'mubadara_checkout_section.dart';

/// Delivery mode: the address and the Mubadara delivery slots, unchanged
/// from today's delivery flow but shown inline.
class MubadaraCheckoutDeliverySection extends StatelessWidget {
  const MubadaraCheckoutDeliverySection({super.key, required this.cart});

  final Cart cart;

  @override
  Widget build(BuildContext context) {
    final content = cart.cartContent;
    final DeliveryType? deliveryType =
        content is CartContent ? content.normalDelivery : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _AddressSection(address: cart.shippingAddressDetails),
        if (deliveryType != null) ...[
          const SizedBox(height: 24),
          _DeliverySlotsSection(deliveryType: deliveryType),
        ],
      ],
    );
  }
}

class _AddressSection extends ConsumerWidget {
  const _AddressSection({required this.address});

  final Address? address;

  Future<void> _changeAddress(BuildContext context, WidgetRef ref) async {
    final selected = await showAdaptiveModalBottomSheet<Address?>(
      context: context,
      builder: (_) => const AddressesSelector(),
    );
    if (selected == null) return;
    await ref
        .read(mubadaraCheckoutControllerProvider.notifier)
        .changeAddress(selected);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final address = this.address;
    return MubadaraCheckoutSection(
      title: S.of(context).deliverTo,
      isRequired: address == null,
      trailing: address != null
          ? MubadaraCheckoutPillButton(
              label: S.of(context).change,
              onPressed: () => _changeAddress(context, ref))
          : null,
      child: address == null
          ? _AddAddressCard(onTap: () => _changeAddress(context, ref))
          : MubadaraCheckoutAddressCard(address: address),
    );
  }
}

class _AddAddressCard extends StatelessWidget {
  const _AddAddressCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: MubadaraCheckoutCard(
        child: Row(
          children: [
            const Icon(Icons.add_location_alt_outlined,
                color: AppColors.navyBlue),
            const SizedBox(width: 10),
            Text(S.of(context).addDeliveryAddress,
                style:
                    AppTextStyles.bold14.copyWith(color: AppColors.navyBlue)),
          ],
        ),
      ),
    );
  }
}

class _DeliverySlotsSection extends ConsumerWidget {
  const _DeliverySlotsSection({required this.deliveryType});

  final DeliveryType deliveryType;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(mubadaraCheckoutControllerProvider.notifier);
    return MubadaraCheckoutSection(
      title: S.of(context).deliveryTime,
      isRequired: true,
      child: MubadaraCheckoutDeliverySlots(
        deliveryType: deliveryType,
        pickedDate: ref.watch(mubadaraCheckoutControllerProvider
            .select((state) => state.deliveryDate)),
        onDateTap: controller.showDeliveryDate,
        onSlotSelected: (date, timeSlotId) =>
            controller.selectDeliverySlot(date: date, timeSlotId: timeSlotId),
      ),
    );
  }
}
