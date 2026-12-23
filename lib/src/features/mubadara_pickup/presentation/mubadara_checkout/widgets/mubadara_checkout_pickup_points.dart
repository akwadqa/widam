import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:map_launcher/map_launcher.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../common_widgets/app_shimmer.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../../../utils/date_label.dart';
import '../../../../cart/domain/cart/fulfilment/fulfilment.dart';
import '../../../domain/pickup_point/mubadara_pickup_point.dart';
import '../../../domain/pickup_point/mubadara_pickup_points.dart';
import '../../utils/mubadara_pickup_errors.dart';
import '../mubadara_checkout_controller.dart';
import 'mubadara_checkout_section.dart';

/// The pickup points that can take the cart, then the ones that can't with
/// their reason. Choosing a point saves it on the cart.
class MubadaraCheckoutPickupPoints extends ConsumerWidget {
  const MubadaraCheckoutPickupPoints({super.key, required this.fulfilment});

  final Fulfilment fulfilment;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pointsAsync = ref.watch(
        mubadaraCheckoutControllerProvider.select((state) => state.pickupPoints));
    final controller = ref.read(mubadaraCheckoutControllerProvider.notifier);
    return MubadaraCheckoutSection(
      title: S.of(context).pickupPlace,
      isRequired: true,
      child: switch (pointsAsync) {
        AsyncData(:final value) => _PointsList(
            points: value,
            selectedPointId: fulfilment.pickupPointId,
            canSwitchToDelivery: fulfilment.isDeliveryAvailable,
          ),
        AsyncError(:final error) => _PointsError(
            message: localizedPickupErrorMessage(error, S.of(context)),
            onRetry: controller.reloadPickupChoices,
          ),
        _ => const _PointsSkeleton(),
      },
    );
  }
}

class _PointsList extends ConsumerWidget {
  const _PointsList({
    required this.points,
    required this.selectedPointId,
    required this.canSwitchToDelivery,
  });

  final MubadaraPickupPoints points;
  final String? selectedPointId;
  final bool canSwitchToDelivery;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(mubadaraCheckoutControllerProvider.notifier);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (points.eligible.isEmpty)
          _NoEligiblePoints(
            onSwitchToDelivery: canSwitchToDelivery
                ? () => controller.selectMode(FulfilmentMode.delivery)
                : null,
          ),
        for (final point in points.eligible) ...[
          _PointCard(
            point: point,
            isSelected: point.pickupPointId == selectedPointId,
            onTap: () => controller.selectPickupPoint(point.pickupPointId),
          ),
          const SizedBox(height: 8),
        ],
        if (points.ineligible.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(S.of(context).unavailablePickupPoints,
              style: AppTextStyles.bold13.copyWith(color: AppColors.slateGray)),
          const SizedBox(height: 8),
          for (final point in points.ineligible) ...[
            _PointCard(point: point, isSelected: false, onTap: null),
            const SizedBox(height: 8),
          ],
        ],
      ],
    );
  }
}

class _PointCard extends StatelessWidget {
  const _PointCard({
    required this.point,
    required this.isSelected,
    required this.onTap,
  });

  final MubadaraPickupPoint point;
  final bool isSelected;

  /// `null` for a point that can't take the cart.
  final VoidCallback? onTap;

  static const double _iconBoxSize = 44;
  static const double _radioSize = 22;

  bool get _isEligible => onTap != null;

  @override
  Widget build(BuildContext context) {
    final coordinates = point.coordinates;
    final latitude = coordinates?.latitude;
    final longitude = coordinates?.longitude;
    final area = point.location ?? point.address ?? point.description;
    final detail = _isEligible
        ? _nextSlotText(context)
        : _reasonText(S.of(context), point.ineligibleReason);
    final foreground = _isEligible ? AppColors.navyBlue : AppColors.steelGray;
    return Material(
      color: isSelected
          ? AppColors.snowBlue
          : _isEligible
              ? Colors.white
              : AppColors.whiteSmoke,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(
          color: isSelected ? AppColors.navyBlue : AppColors.borderGray,
          width: isSelected ? 2 : 1,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: isSelected ? null : onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                width: _iconBoxSize,
                height: _iconBoxSize,
                decoration: BoxDecoration(
                  color: AppColors.iceBlue,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(Icons.location_on_outlined, color: foreground),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(point.pickupPointName ?? point.pickupPointId,
                        style: AppTextStyles.bold15.copyWith(color: foreground)),
                    if (area != null && area.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(area,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.medium12
                              .copyWith(color: AppColors.slateGray)),
                    ],
                    if (detail != null) ...[
                      const SizedBox(height: 2),
                      Text(detail,
                          style: AppTextStyles.medium12.copyWith(
                              color: _isEligible
                                  ? AppColors.forestGreen
                                  : AppColors.crimson)),
                    ],
                    if (latitude != null && longitude != null)
                      GestureDetector(
                        onTap: () => _openMap(latitude, longitude),
                        child: Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(S.of(context).openMap,
                              style: AppTextStyles.bold12.copyWith(
                                  color: AppColors.navyBlue,
                                  decoration: TextDecoration.underline)),
                        ),
                      ),
                  ],
                ),
              ),
              if (_isEligible) ...[
                const SizedBox(width: 8),
                Container(
                  width: _radioSize,
                  height: _radioSize,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    border: Border.all(
                      color: isSelected
                          ? AppColors.navyBlue
                          : AppColors.philippineSilver,
                      width: isSelected ? 7 : 1.5,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  String? _nextSlotText(BuildContext context) {
    final next = point.nextAvailable;
    final dateFormatted = next?.dateFormatted;
    final timeFormatted = next?.timeFormatted;
    if (dateFormatted == null || timeFormatted == null) return null;
    return S.of(context).nextAvailableSlot(
        '${shortMonthLabel(dateFormatted)} · $timeFormatted');
  }

  static String? _reasonText(S s, PickupIneligibleReason? reason) =>
      switch (reason) {
        PickupIneligibleReason.notOfferedForItem => s.reasonNotOfferedForItem,
        PickupIneligibleReason.noSlotsConfigured => s.reasonNoSlotsConfigured,
        PickupIneligibleReason.insufficientStock => s.reasonInsufficientStock,
        PickupIneligibleReason.noCapacity => s.reasonNoCapacity,
        null => null,
      };

  Future<void> _openMap(double latitude, double longitude) async {
    final maps = await MapLauncher.installedMaps;
    final map = maps.firstOrNull;
    if (map == null) return;
    await map.showMarker(
      coords: Coords(latitude, longitude),
      title: point.pickupPointName ?? point.pickupPointId,
    );
  }
}

class _NoEligiblePoints extends StatelessWidget {
  const _NoEligiblePoints({required this.onSwitchToDelivery});

  final VoidCallback? onSwitchToDelivery;

  @override
  Widget build(BuildContext context) {
    final onSwitchToDelivery = this.onSwitchToDelivery;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: MubadaraCheckoutCard(
        color: AppColors.lightRose,
        child: Row(
          children: [
            Expanded(
              child: Text(S.of(context).noEligiblePickupPoints,
                  style: AppTextStyles.bold13.copyWith(color: AppColors.crimson)),
            ),
            if (onSwitchToDelivery != null)
              MubadaraCheckoutPillButton(
                label: S.of(context).switchToDelivery,
                onPressed: onSwitchToDelivery,
              ),
          ],
        ),
      ),
    );
  }
}

class _PointsError extends StatelessWidget {
  const _PointsError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return MubadaraCheckoutCard(
      child: Row(
        children: [
          Expanded(
            child: Text(message,
                style:
                    AppTextStyles.medium13.copyWith(color: AppColors.crimson)),
          ),
          TextButton(onPressed: onRetry, child: Text(S.of(context).tryAgain)),
        ],
      ),
    );
  }
}

class _PointsSkeleton extends StatelessWidget {
  const _PointsSkeleton();

  @override
  Widget build(BuildContext context) {
    return const AppShimmer(
      child: Column(
        children: [
          AppSkeletonBox(height: 74, radius: 18),
          SizedBox(height: 8),
          AppSkeletonBox(height: 74, radius: 18),
        ],
      ),
    );
  }
}
