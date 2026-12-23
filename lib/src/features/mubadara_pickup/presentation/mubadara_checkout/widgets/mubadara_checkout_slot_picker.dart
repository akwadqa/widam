import 'package:flutter/material.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../../../utils/date_label.dart';

class MubadaraCheckoutDateOption {
  const MubadaraCheckoutDateOption({
    required this.date,
    required this.dateFormatted,
    required this.isEnabled,
  });

  final String date;

  /// The API's label, for example "Tomorrow, 01 December".
  final String dateFormatted;
  final bool isEnabled;
}

class MubadaraCheckoutSlotOption {
  const MubadaraCheckoutSlotOption({
    required this.timeSlotId,
    required this.timeFormatted,
    required this.isFull,
  });

  final String timeSlotId;
  final String timeFormatted;
  final bool isFull;
}

/// A row of date cards over a two-column grid of time slots. Full slots are
/// greyed out, struck through and can't be chosen.
class MubadaraCheckoutSlotPicker extends StatelessWidget {
  const MubadaraCheckoutSlotPicker({
    super.key,
    required this.dates,
    required this.shownDate,
    required this.slots,
    required this.selectedDate,
    required this.selectedTimeSlotId,
    required this.onDateTap,
    required this.onSlotTap,
  });

  final List<MubadaraCheckoutDateOption> dates;
  final String? shownDate;
  final List<MubadaraCheckoutSlotOption> slots;

  /// The date and slot saved on the cart.
  final String? selectedDate;
  final String? selectedTimeSlotId;
  final ValueChanged<String> onDateTap;
  final ValueChanged<MubadaraCheckoutSlotOption> onSlotTap;

  static const double _dateHeight = 62;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          height: _dateHeight,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: dates.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final date = dates[index];
              return _DateCard(
                option: date,
                isSelected: date.date == shownDate,
                onTap: date.isEnabled ? () => onDateTap(date.date) : null,
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            mainAxisExtent: 48,
          ),
          itemCount: slots.length,
          itemBuilder: (context, index) {
            final slot = slots[index];
            final isSelected = shownDate == selectedDate &&
                slot.timeSlotId == selectedTimeSlotId;
            return _SlotCard(
              option: slot,
              isSelected: isSelected,
              onTap: slot.isFull || isSelected ? null : () => onSlotTap(slot),
            );
          },
        ),
      ],
    );
  }
}

class _DateCard extends StatelessWidget {
  const _DateCard(
      {required this.option, required this.isSelected, required this.onTap});

  final MubadaraCheckoutDateOption option;
  final bool isSelected;
  final VoidCallback? onTap;

  static const double _width = 108;

  @override
  Widget build(BuildContext context) {
    // "Tomorrow, 01 December" → "01 Dec" over "Tomorrow".
    final parts = shortMonthLabel(option.dateFormatted).split(',');
    final day = parts.last.trim();
    final label = parts.length > 1 ? parts.first.trim() : '';
    final foreground = isSelected
        ? Colors.white
        : option.isEnabled
            ? AppColors.navyBlue
            : AppColors.steelGray;
    return Material(
      color: isSelected ? AppColors.navyBlue : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: isSelected ? AppColors.navyBlue : AppColors.borderGray,
          width: isSelected ? 2 : 1,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: SizedBox(
          width: _width,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(day,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.heavy15.copyWith(color: foreground)),
              if (label.isNotEmpty)
                Text(label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.medium11.copyWith(color: foreground)),
            ],
          ),
        ),
      ),
    );
  }
}

class _SlotCard extends StatelessWidget {
  const _SlotCard(
      {required this.option, required this.isSelected, required this.onTap});

  final MubadaraCheckoutSlotOption option;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isFull = option.isFull;
    final foreground = isFull ? AppColors.steelGray : AppColors.navyBlue;
    return Material(
      color: isSelected
          ? AppColors.aliceBlue
          : isFull
              ? AppColors.whiteSmoke
              : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(
          color: isSelected
              ? AppColors.navyBlue
              : isFull
                  ? AppColors.segmentBlue
                  : AppColors.borderGray,
          width: isSelected ? 2 : 1,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isSelected) ...[
              const Icon(Icons.check_rounded,
                  size: 16, color: AppColors.navyBlue),
              const SizedBox(width: 4),
            ],
            Flexible(
              child: Text(
                option.timeFormatted,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.bold13.copyWith(
                  color: foreground,
                  decoration: isFull ? TextDecoration.lineThrough : null,
                ),
              ),
            ),
            if (isFull) ...[
              const SizedBox(width: 4),
              Text(S.of(context).slotFull,
                  style: AppTextStyles.medium11.copyWith(color: foreground)),
            ],
          ],
        ),
      ),
    );
  }
}
