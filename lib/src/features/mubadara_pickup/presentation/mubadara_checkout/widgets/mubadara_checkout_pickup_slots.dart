import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../../cart/domain/cart/fulfilment/fulfilment.dart';
import '../../utils/mubadara_pickup_errors.dart';
import '../mubadara_checkout_controller.dart';
import 'mubadara_checkout_delivery_section.dart';
import 'mubadara_checkout_section.dart';
import 'mubadara_checkout_slot_picker.dart';

/// Dates and slots at the chosen point. Capacity is counted in pieces; full
/// slots can't be chosen.
class MubadaraCheckoutPickupSlots extends ConsumerWidget {
  const MubadaraCheckoutPickupSlots({
    super.key,
    required this.fulfilment,
    required this.pickupPointName,
  });

  final Fulfilment fulfilment;
  final String? pickupPointName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final slotsAsync = ref.watch(
        mubadaraCheckoutControllerProvider.select((state) => state.pickupSlots));
    final shownDate = ref.watch(
        mubadaraCheckoutControllerProvider.select((state) => state.pickupDate));
    final controller = ref.read(mubadaraCheckoutControllerProvider.notifier);
    final hasPoint = fulfilment.pickupPointId != null;
    final pickupPointName = this.pickupPointName;
    return MubadaraCheckoutSection(
      title: S.of(context).pickupTimeTitle,
      subtitle: !hasPoint
          ? S.of(context).choosePickupPlaceFirst
          : pickupPointName != null
              ? S.of(context).pickupSlotsAt(pickupPointName)
              : null,
      isRequired: true,
      child: !hasPoint
          ? const SizedBox.shrink()
          : switch (slotsAsync) {
              AsyncData(:final value?) => value.dates.isEmpty
                  ? Text(S.of(context).noPickupSlots,
                      style: AppTextStyles.medium13
                          .copyWith(color: AppColors.slateGray))
                  : MubadaraCheckoutSlotPicker(
                      dates: [
                        for (final date in value.dates)
                          MubadaraCheckoutDateOption(
                            date: date.date,
                            dateFormatted: date.dateFormatted,
                            isEnabled: date.timeSlots.isNotEmpty,
                          ),
                      ],
                      shownDate: shownDate,
                      slots: [
                        for (final slot in value.dates
                                .where((date) => date.date == shownDate)
                                .firstOrNull
                                ?.timeSlots ??
                            const [])
                          MubadaraCheckoutSlotOption(
                            timeSlotId: slot.timeSlotId,
                            timeFormatted: slot.timeFormatted,
                            isFull: !slot.isBookable,
                          ),
                      ],
                      selectedDate: fulfilment.deliveryDate,
                      selectedTimeSlotId: fulfilment.timeSlotId,
                      onDateTap: controller.showPickupDate,
                      onSlotTap: (slot) {
                        final date = shownDate;
                        if (date == null) return;
                        controller.selectPickupSlot(
                            date: date, timeSlotId: slot.timeSlotId);
                      },
                    ),
              AsyncError(:final error) => Row(
                  children: [
                    Expanded(
                      child: Text(
                          localizedPickupErrorMessage(error, S.of(context)),
                          style: AppTextStyles.medium13
                              .copyWith(color: AppColors.crimson)),
                    ),
                    TextButton(
                        onPressed: controller.reloadPickupChoices,
                        child: Text(S.of(context).tryAgain)),
                  ],
                ),
              _ => const MubadaraCheckoutSlotsSkeleton(),
            },
    );
  }
}
