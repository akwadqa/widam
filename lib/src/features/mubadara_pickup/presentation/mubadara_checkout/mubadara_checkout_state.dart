import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../cart/domain/cart/fulfilment/fulfilment_notice.dart';
import '../../domain/pickup_point/mubadara_pickup_points.dart';
import '../../domain/pickup_slots/mubadara_pickup_slots.dart';

part 'mubadara_checkout_state.freezed.dart';

@freezed
abstract class MubadaraCheckoutState with _$MubadaraCheckoutState {
  const factory MubadaraCheckoutState({
    /// Points for the cart; loaded only in pickup mode.
    @Default(AsyncLoading()) AsyncValue<MubadaraPickupPoints> pickupPoints,

    /// Slots at the chosen point; `null` while no point is chosen.
    @Default(AsyncData(null)) AsyncValue<MubadaraPickupSlots?> pickupSlots,

    /// The date whose pickup slots are shown.
    String? pickupDate,

    /// The date whose delivery slots are shown.
    String? deliveryDate,

    /// Any change saved to the cart (mode, point, slot, collector, QID,
    /// address, payment). `AsyncData(null)` means idle.
    @Default(AsyncData(null)) AsyncValue<void> cartUpdate,

    /// Notices from the latest cart answer, shown once.
    @Default(<FulfilmentNotice>[]) List<FulfilmentNotice> notices,
  }) = _MubadaraCheckoutState;
}
