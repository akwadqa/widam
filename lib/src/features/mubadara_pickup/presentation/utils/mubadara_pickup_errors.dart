import '../../../../../generated/l10n.dart';
import '../../../../network/exception/dio_exceptions.dart';

/// The `data.code` values the Mubadara pickup endpoints send with an error.
/// The API message is English only, so the app shows its own text per code.
enum MubadaraPickupErrorCode {
  pickupNotOffered('pickup_not_offered'),
  deliveryNotOffered('delivery_not_offered'),
  pickupNotConfigured('pickup_not_configured'),
  pickupPointNotEligible('pickup_point_not_eligible'),
  pickupPointRequired('pickup_point_required'),
  timeSlotRequired('time_slot_required'),
  timeSlotNotAvailable('time_slot_not_available'),
  collectorTypeRequired('collector_type_required'),
  collectorDetailsRequired('collector_details_required'),
  invalidCollectorQid('invalid_collector_qid'),
  onlinePaymentRequired('online_payment_required'),
  pickupNotReady('pickup_not_ready'),
  insufficientStock('insufficient_stock');

  const MubadaraPickupErrorCode(this.apiValue);
  final String apiValue;

  static MubadaraPickupErrorCode? fromError(Object error) {
    if (error is! ApiException) return null;
    final code = error.code;
    for (final value in values) {
      if (value.apiValue == code) return value;
    }
    return null;
  }

  /// Errors that mean the cart's pickup choices changed on the server, so the
  /// cart, points and slots should be loaded again.
  bool get invalidatesPickupChoices => switch (this) {
        pickupPointNotEligible ||
        timeSlotNotAvailable ||
        pickupNotReady ||
        insufficientStock ||
        pickupNotConfigured =>
          true,
        _ => false,
      };

  String message(S s) => switch (this) {
        pickupNotOffered => s.errPickupNotOffered,
        deliveryNotOffered => s.errDeliveryNotOffered,
        pickupNotConfigured => s.errPickupNotConfigured,
        pickupPointNotEligible => s.errPickupPointNotEligible,
        pickupPointRequired => s.errPickupPointRequired,
        timeSlotRequired => s.errTimeSlotRequired,
        timeSlotNotAvailable => s.errTimeSlotNotAvailable,
        collectorTypeRequired => s.errCollectorTypeRequired,
        collectorDetailsRequired => s.errCollectorDetailsRequired,
        invalidCollectorQid => s.errInvalidCollectorQid,
        onlinePaymentRequired => s.errOnlinePaymentRequired,
        pickupNotReady => s.errPickupNotReady,
        insufficientStock => s.errInsufficientStock,
      };
}

/// The text to show for [error]: the app's own text for a known pickup error
/// code, otherwise the error's message.
String localizedPickupErrorMessage(Object error, S s) =>
    MubadaraPickupErrorCode.fromError(error)?.message(s) ?? error.toString();
