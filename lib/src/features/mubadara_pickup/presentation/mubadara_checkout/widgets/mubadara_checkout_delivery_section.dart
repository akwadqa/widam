import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../common_widgets/app_shimmer.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../../../utils/utils.dart';
import '../../../../addresses/domain/address/address.dart';
import '../../../../addresses/presentation/addresses/addresses_selector/addresses_selector.dart';
import '../../../../cart/domain/cart/cart.dart';
import '../../../../cart/domain/cart/cart_content.dart';
import '../../../../cart/domain/cart/delivery_type.dart';
import '../../../../time_slots/data/time_slots_repository.dart';
import '../mubadara_checkout_controller.dart';
import 'mubadara_checkout_section.dart';
import 'mubadara_checkout_slot_picker.dart';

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
          : MubadaraCheckoutCard(
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: AppColors.iceBlue,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(Icons.location_on_outlined,
                        color: AppColors.navyBlue),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            _AddressTypeTag(text: address.addressTitle),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(address.fullName,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.bold14
                                      .copyWith(color: AppColors.navyBlue)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 3),
                        Text(
                          [
                            address.buildingNo,
                            address.streetNo,
                            address.zone,
                          ].nonNulls.where((part) => part.isNotEmpty).join('، '),
                          style: AppTextStyles.medium13
                              .copyWith(color: AppColors.slateGray),
                        ),
                        const SizedBox(height: 3),
                        Text(address.phone,
                            textDirection: TextDirection.ltr,
                            style: AppTextStyles.bold13
                                .copyWith(color: AppColors.navyBlue)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}

class _AddressTypeTag extends StatelessWidget {
  const _AddressTypeTag({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.iceBlue,
        borderRadius: BorderRadius.circular(11),
      ),
      child: Text(text,
          style: AppTextStyles.bold11.copyWith(color: AppColors.navyBlue)),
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
                style: AppTextStyles.bold14.copyWith(color: AppColors.navyBlue)),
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
    final geofenceAsync = ref.watch(geofenceDetailsProvider);
    final pickedDate = ref.watch(
        mubadaraCheckoutControllerProvider.select((state) => state.deliveryDate));
    final controller = ref.read(mubadaraCheckoutControllerProvider.notifier);
    return MubadaraCheckoutSection(
      title: S.of(context).deliveryTime,
      isRequired: true,
      child: geofenceAsync.when(
        data: (geofence) {
          final method = geofence.deliveryMethods
              .where((method) =>
                  method.deliveryMethodId == deliveryType.deliveryMethodId)
              .firstOrNull;
          final dates = method?.timeSlotGroup.dates ?? const [];
          if (dates.isEmpty) {
            return Text(S.of(context).noDeliverySlots,
                style:
                    AppTextStyles.medium13.copyWith(color: AppColors.slateGray));
          }
          final shownDate = pickedDate ??
              deliveryType.deliveryDate?.date ??
              dates
                  .where((date) => date.timeSlots?.isNotEmpty ?? false)
                  .firstOrNull
                  ?.date;
          final slots = dates
                  .where((date) => date.date == shownDate)
                  .firstOrNull
                  ?.timeSlots ??
              const [];
          return MubadaraCheckoutSlotPicker(
            dates: [
              for (final date in dates)
                MubadaraCheckoutDateOption(
                  date: date.date,
                  dateFormatted: date.dateFormatted,
                  isEnabled: date.timeSlots?.isNotEmpty ?? false,
                ),
            ],
            shownDate: shownDate,
            slots: [
              for (final slot in slots)
                if (slot.timeSlotId case final timeSlotId?)
                  MubadaraCheckoutSlotOption(
                    timeSlotId: timeSlotId,
                    timeFormatted: slot.timeFormatted,
                    isFull: slot.timeslotOverload == 1,
                  ),
            ],
            selectedDate: deliveryType.deliveryDate?.date,
            selectedTimeSlotId: deliveryType.timeSlot?.timeSlotId,
            onDateTap: controller.showDeliveryDate,
            onSlotTap: (slot) {
              if (shownDate == null) return;
              controller.selectDeliverySlot(
                  date: shownDate, timeSlotId: slot.timeSlotId);
            },
          );
        },
        error: (error, _) => _SlotsError(
          message: error.toString(),
          onRetry: () => ref.invalidate(geofenceDetailsProvider),
        ),
        loading: () => const MubadaraCheckoutSlotsSkeleton(),
      ),
    );
  }
}

class _SlotsError extends StatelessWidget {
  const _SlotsError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(message,
              style: AppTextStyles.medium13.copyWith(color: AppColors.crimson)),
        ),
        TextButton(onPressed: onRetry, child: Text(S.of(context).tryAgain)),
      ],
    );
  }
}

/// Placeholder for the date cards and slots while they load.
class MubadaraCheckoutSlotsSkeleton extends StatelessWidget {
  const MubadaraCheckoutSlotsSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return AppShimmer(
      child: Column(
        children: [
          const Row(
            children: [
              Expanded(child: AppSkeletonBox(height: 62, radius: 16)),
              SizedBox(width: 8),
              Expanded(child: AppSkeletonBox(height: 62, radius: 16)),
              SizedBox(width: 8),
              Expanded(child: AppSkeletonBox(height: 62, radius: 16)),
            ],
          ),
          const SizedBox(height: 12),
          for (var row = 0; row < 2; row++) ...[
            const Row(
              children: [
                Expanded(child: AppSkeletonBox(height: 48, radius: 14)),
                SizedBox(width: 8),
                Expanded(child: AppSkeletonBox(height: 48, radius: 14)),
              ],
            ),
            const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }
}
