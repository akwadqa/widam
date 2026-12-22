import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../common_widgets/app_shimmer.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../../cart/domain/cart/delivery_type.dart';
import '../../../../time_slots/data/time_slots_repository.dart';
import 'mubadara_checkout_slot_picker.dart';

/// The dates and slots of [deliveryType]'s delivery method.
class MubadaraCheckoutDeliverySlots extends ConsumerWidget {
  const MubadaraCheckoutDeliverySlots({
    super.key,
    required this.deliveryType,
    required this.pickedDate,
    required this.onDateTap,
    required this.onSlotSelected,
    this.canUseOtherMethod = false,
  });

  final DeliveryType deliveryType;

  /// The date the customer opened; the cart's date when `null`.
  final String? pickedDate;
  final ValueChanged<String> onDateTap;
  final void Function(String date, String timeSlotId) onSlotSelected;

  /// Whether to show the first method's slots when the geofence doesn't list
  /// [deliveryType]'s method.
  final bool canUseOtherMethod;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref.watch(geofenceDetailsProvider).when(
          data: (geofence) {
            final methods = geofence.deliveryMethods;
            final method = methods
                    .where((method) =>
                        method.deliveryMethodId ==
                        deliveryType.deliveryMethodId)
                    .firstOrNull ??
                (canUseOtherMethod ? methods.firstOrNull : null);
            final dates = method?.timeSlotGroup.dates ?? const [];
            if (dates.isEmpty) {
              return Text(S.of(context).noDeliverySlots,
                  style: AppTextStyles.medium13
                      .copyWith(color: AppColors.slateGray));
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
              onDateTap: onDateTap,
              onSlotTap: (slot) {
                if (shownDate == null) return;
                onSlotSelected(shownDate, slot.timeSlotId);
              },
            );
          },
          error: (error, _) => _SlotsError(
            message: error.toString(),
            onRetry: () => ref.invalidate(geofenceDetailsProvider),
          ),
          loading: () => const MubadaraCheckoutSlotsSkeleton(),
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
