import 'feast_options.dart';

/// Values of the kitchen options that the app treats specially.
enum FeastFixedValue {
  /// Cooks the lamb whole, so it fits on one tray only.
  noCutting('No Cutting'),
  oneTray('1');

  const FeastFixedValue(this.apiValue);

  final String apiValue;
}

extension FeastOptionX on FeastOption {
  /// Whether the values are tray counts: the API doesn't mark this option, but
  /// it is the only one whose values are all numbers.
  bool get isTrayCount =>
      values.isNotEmpty &&
      values.every((value) => int.tryParse(value.value) != null);

  FeastOptionValue? find(String? value) =>
      values.where((option) => option.value == value).firstOrNull;

  double get lowestPrice => values.isEmpty
      ? 0
      : values
          .map((value) => value.price)
          .reduce((lowest, price) => price < lowest ? price : lowest);
}

/// [selected] is the chosen value by option id.
extension FeastKitchenX on FeastKitchen {
  /// The dishes the kitchen cooks: the API doesn't mark this option, so these
  /// are the values that are neither a cut nor a tray count.
  List<String> get dishes => [
        for (final option in options)
          if (!option.isTrayCount &&
              option.find(FeastFixedValue.noCutting.apiValue) == null)
            for (final value in option.values) value.valueTitle,
      ];

  /// What the cheapest choices of this kitchen add to the base price.
  double get lowestCharge =>
      options.fold(0, (sum, option) => sum + option.lowestPrice);

  double chargeOf(Map<String, String> selected) => options.fold(
      0,
      (sum, option) =>
          sum + (option.find(selected[option.optionId])?.price ?? 0));

  int selectedCount(Map<String, String> selected) => options
      .where((option) => option.find(selected[option.optionId]) != null)
      .length;

  bool isComplete(Map<String, String> selected) =>
      options.isNotEmpty && selectedCount(selected) == options.length;

  /// Whether [option] can only be one tray, because the lamb stays whole.
  bool isLockedToOneTray(FeastOption option, Map<String, String> selected) =>
      option.isTrayCount &&
      option.find(FeastFixedValue.oneTray.apiValue) != null &&
      options.any((other) =>
          selected[other.optionId] == FeastFixedValue.noCutting.apiValue);

  /// [selected] without values this kitchen doesn't offer, and with one tray
  /// when the lamb stays whole.
  Map<String, String> normalize(Map<String, String> selected) => {
        for (final option in options)
          if (isLockedToOneTray(option, selected))
            option.optionId: FeastFixedValue.oneTray.apiValue
          else if (option.find(selected[option.optionId]) case final value?)
            option.optionId: value.value,
      };
}
