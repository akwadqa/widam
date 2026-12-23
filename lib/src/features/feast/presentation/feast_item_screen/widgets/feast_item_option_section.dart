import 'package:flutter/material.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../domain/feast_kitchen_x.dart';
import '../../../domain/feast_options.dart';
import 'feast_item_value_card.dart';

/// One numbered option of the kitchen, with its values as cards.
class FeastItemOptionSection extends StatelessWidget {
  const FeastItemOptionSection({
    super.key,
    required this.number,
    required this.option,
    required this.selectedValue,
    required this.currency,
    required this.isLocked,
    required this.onSelected,
  });

  final int number;
  final FeastOption option;
  final String? selectedValue;
  final String currency;

  /// Whether only one tray can be chosen.
  final bool isLocked;
  final ValueChanged<String> onSelected;

  static const int _columns = 3;
  static const double _gap = 8;

  @override
  Widget build(BuildContext context) {
    final values = option.values;
    final hasImages = values.any((value) => value.valueImage != null);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 10,
      children: [
        _SectionTitle(number: number, title: option.optionTitle),
        for (var i = 0; i < values.length; i += _columns)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: _gap,
              children: [
                for (var j = i; j < i + _columns; j++)
                  Expanded(
                    child: j < values.length
                        ? FeastItemValueCard(
                            value: values[j],
                            currency: currency,
                            hasImage: hasImages,
                            isSelected: values[j].value == selectedValue,
                            isLocked: isLocked &&
                                values[j].value !=
                                    FeastFixedValue.oneTray.apiValue,
                            onTap: () => onSelected(values[j].value),
                          )
                        : const SizedBox.shrink(),
                  ),
              ],
            ),
          ),
        if (isLocked) const _OneTrayNote(),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.number, required this.title});

  final int number;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 8,
      children: [
        Container(
          width: 22,
          height: 22,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
              color: AppColors.navyBlue, shape: BoxShape.circle),
          child: Text('$number',
              style: AppTextStyles.bold12
                  .copyWith(color: Colors.white, height: 1)),
        ),
        Expanded(
          child: Text(title,
              style: AppTextStyles.bold16.copyWith(color: AppColors.navyBlue)),
        ),
        Text(S.of(context).required,
            style: AppTextStyles.medium11.copyWith(color: AppColors.red)),
      ],
    );
  }
}

class _OneTrayNote extends StatelessWidget {
  const _OneTrayNote();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.seashell,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        spacing: 6,
        children: [
          const Icon(Icons.lock_outline_rounded,
              size: 14, color: AppColors.russet),
          Expanded(
            child: Text(S.of(context).wholeLambOneTray,
                style:
                    AppTextStyles.medium11.copyWith(color: AppColors.russet)),
          ),
        ],
      ),
    );
  }
}
