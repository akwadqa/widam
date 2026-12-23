import 'package:freezed_annotation/freezed_annotation.dart';

part 'feast_line.freezed.dart';
part 'feast_line.g.dart';

/// What was chosen for a feast line of the cart or of an order.
@freezed
abstract class FeastLine with _$FeastLine {
  const FeastLine._();

  const factory FeastLine({
    required String kitchenId,
    String? kitchenTitle,
    @Default([]) List<FeastLineOption> options,
    int? isAvailable,
  }) = _FeastLine;

  factory FeastLine.fromJson(Map<String, dynamic> json) =>
      _$FeastLineFromJson(json);

  /// Whether the kitchen or one of the values is no longer offered.
  bool get isUnavailable => isAvailable == 0;
}

@freezed
abstract class FeastLineOption with _$FeastLineOption {
  const factory FeastLineOption({
    required String optionId,
    String? optionTitle,
    required String value,
    String? valueTitle,
  }) = _FeastLineOption;

  factory FeastLineOption.fromJson(Map<String, dynamic> json) =>
      _$FeastLineOptionFromJson(json);
}
