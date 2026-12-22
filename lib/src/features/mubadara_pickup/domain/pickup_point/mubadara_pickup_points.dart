import 'package:freezed_annotation/freezed_annotation.dart';

import 'mubadara_pickup_point.dart';

part 'mubadara_pickup_points.freezed.dart';
part 'mubadara_pickup_points.g.dart';

/// The answer of `get_pickup_points`: the points that can take the cart and
/// the ones that can't.
@freezed
abstract class MubadaraPickupPoints with _$MubadaraPickupPoints {
  const MubadaraPickupPoints._();

  const factory MubadaraPickupPoints({
    @Default(0) num cartTotalPcs,
    @Default(0) int deliveryAvailable,
    required String? selectedPickupPoint,
    @Default(<MubadaraPickupPoint>[]) List<MubadaraPickupPoint> eligible,
    @Default(<MubadaraPickupPoint>[]) List<MubadaraPickupPoint> ineligible,
  }) = _MubadaraPickupPoints;

  factory MubadaraPickupPoints.fromJson(Map<String, dynamic> json) =>
      _$MubadaraPickupPointsFromJson(json);

  bool get isDeliveryAvailable => deliveryAvailable == 1;
}
