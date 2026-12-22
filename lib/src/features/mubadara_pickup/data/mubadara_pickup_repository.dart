import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../common_models/response/app_response.dart';
import '../../../constants/end_points.dart';
import '../../../network/exception/dio_exceptions.dart';
import '../../../network/services/dio_client.dart';
import '../../../network/services/network_service.dart';
import '../domain/pickup_point/mubadara_pickup_points.dart';
import '../domain/pickup_slots/mubadara_pickup_slots.dart';

part 'mubadara_pickup_repository.g.dart';

@Riverpod(keepAlive: true)
MubadaraPickupRepository mubadaraPickupRepository(Ref ref) =>
    MubadaraPickupRepository(ref.watch(networkServiceProvider()));

/// Pickup points and slots for a Mubadara cart. The cart itself, including
/// the chosen point, slot and collector, is saved through the cart endpoint.
class MubadaraPickupRepository {
  const MubadaraPickupRepository(this._networkService);

  final NetworkService _networkService;

  Future<MubadaraPickupPoints> getPickupPoints(
      {required String quotationId}) async {
    final response = await _networkService.get(
      EndPoints.mubadaraPickupPoints,
      queryParameters: {'quotation_id': quotationId},
    );
    final appResponse = AppResponse<MubadaraPickupPoints>.fromJson(
        response.data, (json) => MubadaraPickupPoints.fromJson(json));
    if (appResponse.error == 1) {
      throw AppException(appResponse.message);
    }
    return appResponse.data;
  }

  Future<MubadaraPickupSlots> getPickupSlots({
    required String quotationId,
    required String pickupPointId,
    String? deliveryDate,
  }) async {
    final response = await _networkService.get(
      EndPoints.mubadaraPickupSlots,
      queryParameters: {
        'quotation_id': quotationId,
        'pickup_point': pickupPointId,
        if (deliveryDate != null) 'delivery_date': deliveryDate,
      },
    );
    final appResponse = AppResponse<MubadaraPickupSlots>.fromJson(
        response.data, (json) => MubadaraPickupSlots.fromJson(json));
    if (appResponse.error == 1) {
      throw AppException(appResponse.message);
    }
    return appResponse.data;
  }
}
