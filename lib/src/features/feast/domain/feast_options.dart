import 'package:freezed_annotation/freezed_annotation.dart';

part 'feast_options.freezed.dart';
part 'feast_options.g.dart';

/// The kitchens that can cook a feast item.
@freezed
abstract class FeastOptions with _$FeastOptions {
  const factory FeastOptions({
    @Default([]) List<FeastKitchen> kitchens,
  }) = _FeastOptions;

  factory FeastOptions.fromJson(Map<String, dynamic> json) =>
      _$FeastOptionsFromJson(json);
}

@freezed
abstract class FeastKitchen with _$FeastKitchen {
  const factory FeastKitchen({
    required String kitchenId,
    required String kitchenTitle,
    @Default([]) List<FeastOption> options,
  }) = _FeastKitchen;

  factory FeastKitchen.fromJson(Map<String, dynamic> json) =>
      _$FeastKitchenFromJson(json);
}

/// One choice of a kitchen, e.g. the cooking type. It takes exactly one value.
@freezed
abstract class FeastOption with _$FeastOption {
  const factory FeastOption({
    required String optionId,
    required String optionTitle,
    @Default([]) List<FeastOptionValue> values,
  }) = _FeastOption;

  factory FeastOption.fromJson(Map<String, dynamic> json) =>
      _$FeastOptionFromJson(json);
}

@freezed
abstract class FeastOptionValue with _$FeastOptionValue {
  const factory FeastOptionValue({
    required String value,
    required String valueTitle,
    String? valueImage,
    @Default(0) double price,
  }) = _FeastOptionValue;

  factory FeastOptionValue.fromJson(Map<String, dynamic> json) =>
      _$FeastOptionValueFromJson(json);
}
