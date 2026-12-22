import 'package:flutter/material.dart';

import '../../../../../common_widgets/app_cached_network_image.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../../mubadara_pickup/presentation/mubadara_checkout/widgets/mubadara_checkout_section.dart';
import '../../../domain/attribute_value/attribute_value.dart';
import '../../../domain/attribute_variant.dart';
import '../utils/mubadara_item_details_x.dart';
import 'mubadara_item_check_badge.dart';

/// The option groups of the item, e.g. the cutting type, as cards.
class MubadaraItemVariants extends StatelessWidget {
  const MubadaraItemVariants({
    super.key,
    required this.variants,
    required this.selectedItemId,
    required this.onSelected,
  });

  final List<AttributeVariant> variants;
  final String selectedItemId;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 24,
      children: [
        for (final variant in variants)
          MubadaraCheckoutSection(
            title: variant.attributeTitle,
            isRequired: true,
            child: _OptionsGrid(
              variant: variant,
              selectedItemId: selectedItemId,
              onSelected: onSelected,
            ),
          ),
      ],
    );
  }
}

class _OptionsGrid extends StatelessWidget {
  const _OptionsGrid({
    required this.variant,
    required this.selectedItemId,
    required this.onSelected,
  });

  final AttributeVariant variant;
  final String selectedItemId;
  final ValueChanged<String> onSelected;

  static const int _columns = 3;
  static const double _gap = 10;

  @override
  Widget build(BuildContext context) {
    final values = variant.values;
    return Column(
      spacing: _gap,
      children: [
        for (var i = 0; i < values.length; i += _columns)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: _gap,
              children: [
                for (var j = i; j < i + _columns; j++)
                  Expanded(
                    child: j < values.length
                        ? _OptionCard(
                            value: values[j],
                            hasIcon: variant.hasIcons,
                            isSelected:
                                values[j].websiteItemId == selectedItemId,
                            onSelected: onSelected,
                          )
                        : const SizedBox.shrink(),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

class _OptionCard extends StatelessWidget {
  const _OptionCard({
    required this.value,
    required this.hasIcon,
    required this.isSelected,
    required this.onSelected,
  });

  final AttributeValue value;
  final bool hasIcon;
  final bool isSelected;
  final ValueChanged<String> onSelected;

  static const double _outOfStockOpacity = 0.45;

  @override
  Widget build(BuildContext context) {
    final itemId = value.websiteItemId;
    final icon = value.icon;
    final isAvailable = value.inStock == 1 && itemId != null;
    return Semantics(
      button: true,
      selected: isSelected,
      child: Opacity(
        opacity: isAvailable ? 1 : _outOfStockOpacity,
        child: Material(
          color: isSelected ? AppColors.snowBlue : Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: isSelected
                ? const BorderSide(color: AppColors.navyBlue, width: 2)
                : const BorderSide(color: AppColors.borderGray),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: isAvailable && !isSelected ? () => onSelected(itemId) : null,
            child: Stack(
              fit: StackFit.passthrough,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(6, 6, 6, 10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (hasIcon && icon != null) ...[
                        AspectRatio(
                          aspectRatio: 1,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: ColoredBox(
                              color: Colors.white,
                              child: AppCachedNetworkImage(
                                  imageUrl: icon, fit: BoxFit.contain),
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                      ] else
                        const SizedBox(height: 22),
                      Text(value.valueTitle,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.bold12
                              .copyWith(color: AppColors.navyBlue)),
                    ],
                  ),
                ),
                if (isSelected)
                  const PositionedDirectional(
                    top: 6,
                    end: 6,
                    child: MubadaraItemCheckBadge(),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
