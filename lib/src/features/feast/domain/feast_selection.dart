/// The kitchen and the value of each of its options, as the cart API takes
/// them.
class FeastSelection {
  const FeastSelection({required this.kitchenId, required this.values});

  final String kitchenId;

  /// The chosen value by option id.
  final Map<String, String> values;

  Map<String, dynamic> toJson() => {
        'kitchen_id': kitchenId,
        'options': [
          for (final MapEntry(key: optionId, :value) in values.entries)
            {'option_id': optionId, 'value': value},
        ],
      };
}
