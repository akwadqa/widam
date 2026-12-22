import 'package:freezed_annotation/freezed_annotation.dart';

part 'fulfilment_notice.freezed.dart';
part 'fulfilment_notice.g.dart';

/// A change the server made to the pickup choices, shown to the customer once.
@freezed
abstract class FulfilmentNotice with _$FulfilmentNotice {
  const FulfilmentNotice._();

  const factory FulfilmentNotice({
    required String code,
    required String? reason,
    required String? message,
  }) = _FulfilmentNotice;

  factory FulfilmentNotice.fromJson(Map<String, dynamic> json) =>
      _$FulfilmentNoticeFromJson(json);

  FulfilmentNoticeCode? get noticeCode => FulfilmentNoticeCode.fromApi(code);
}

enum FulfilmentNoticeCode {
  pickupPointCleared('pickup_point_cleared'),
  timeSlotChanged('time_slot_changed');

  const FulfilmentNoticeCode(this.apiValue);
  final String apiValue;

  static FulfilmentNoticeCode? fromApi(String value) {
    for (final code in values) {
      if (code.apiValue == value) return code;
    }
    return null;
  }
}
