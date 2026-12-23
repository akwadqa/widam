import '../../../../../../generated/l10n.dart';
import '../../../../../utils/amount_format.dart';
import '../../../domain/attribute_value/attribute_value.dart';
import '../../../domain/attribute_variant.dart';
import '../../../domain/item_details/item_details.dart';

extension MubadaraItemDetailsX on ItemDetails {
  bool get requiresQid => (mubadaraDetails?.qtyPerQid ?? 0) >= 1;

  /// A feast is priced by its options instead.
  bool get hasSlaughterFee => isPriceModifier == 1 && isFeastItem != 1;

  double get slaughterFee => hasSlaughterFee ? priceModifier ?? 0 : 0;

  /// The price of one head, including the mandatory slaughter fee.
  double get unitTotal => price.discountedPrice + slaughterFee;

  String slaughterFeeTitle(S s) {
    final title = priceModifierTitle?.trim() ?? '';
    return title.isEmpty ? s.slaughterFee : title;
  }

  String currencyLabel(S s) => localizedCurrency(price.currency, s);

  /// The options the loaded variant belongs to, e.g. the cutting type.
  Iterable<AttributeValue> get selectedValues => [
        for (final variant in attributeVariants ?? const <AttributeVariant>[])
          ...variant.values.where((v) => v.websiteItemId == websiteItemId),
      ];

  /// The first option group without a choice, if any.
  AttributeVariant? get unselectedVariant => attributeVariants
      ?.where((variant) =>
          !variant.values.any((v) => v.websiteItemId == websiteItemId))
      .firstOrNull;
}

extension AttributeVariantValuesX on AttributeVariant {
  static const String _iconStyle = 'Icon';

  bool get hasIcons => attributeStyle == _iconStyle;

  List<AttributeValue> get values => switch (attributeValue) {
        final List<AttributeValue> values => values,
        final AttributeValue value => [value],
        _ => const [],
      };
}

String formatMubadaraAmount(double amount) => formatAmount(amount);
