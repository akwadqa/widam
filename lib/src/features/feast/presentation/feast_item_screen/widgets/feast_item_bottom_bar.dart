import 'dart:math';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_vibrate/flutter_vibrate.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../global_providers/global_providers.dart';
import '../../../../../routing/app_router.gr.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../../../utils/amount_format.dart';
import '../../../../auth/application/user_data_provider.dart';
import '../../../../items/domain/item_details/item_details.dart';
import '../../../domain/feast_kitchen_x.dart';
import '../../../domain/feast_options.dart';
import '../../cart_conflict_sheet/cart_conflict_sheet.dart';
import '../../widgets/feast_bottom_bar_container.dart';
import '../../widgets/feast_primary_button.dart';
import '../feast_item_controller.dart';
import 'feast_quantity_stepper.dart';

/// The total, the number of lambs, and the add-to-cart button.
class FeastItemBottomBar extends ConsumerWidget {
  const FeastItemBottomBar({
    super.key,
    required this.args,
    required this.item,
    required this.kitchen,
    required this.onChooseKitchen,
  });

  final FeastItemArgs args;
  final ItemDetails item;
  final FeastKitchen? kitchen;
  final VoidCallback onChooseKitchen;

  bool get _isEditing => args.cartLine != null;

  Future<void> _onSave(BuildContext context, WidgetRef ref,
      FeastKitchen kitchen, int quantity) async {
    if (ref.read(userDataProvider) == null) {
      context.pushRoute(const LoginScreen());
      return;
    }
    if (!_isEditing &&
        !await confirmCartAccepts(context, ref, isFeast: true)) {
      return;
    }
    if (!context.mounted) return;
    if (ref.read(canVibrateProvider).value ?? false) {
      Vibrate.feedback(FeedbackType.heavy);
    }
    await ref
        .read(feastItemControllerProvider(args).notifier)
        .save(kitchen, quantity: quantity);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = S.of(context);
    final provider = feastItemControllerProvider(args);
    final selected = ref.watch(provider.select((state) => state.selected));
    final minQuantity = max(1, item.minQty.toInt());
    final quantity = max(
        minQuantity, ref.watch(provider.select((state) => state.quantity)));
    final kitchen = this.kitchen;
    final basePrice = item.price.discountedPrice;
    final charge = kitchen?.chargeOf(selected) ?? 0;
    return FeastBottomBarContainer(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 8,
        children: [
          Row(
            spacing: 12,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      formatPrice((basePrice + charge) * quantity,
                          item.price.currency, s),
                      style: AppTextStyles.heavy18
                          .copyWith(color: AppColors.navyBlue),
                    ),
                    Text(
                      s.feastTotalBreakdown(formatShortAmount(basePrice),
                          formatShortAmount(charge), quantity),
                      style: AppTextStyles.medium11
                          .copyWith(color: AppColors.slateGray),
                    ),
                  ],
                ),
              ),
              FeastQuantityStepper(
                quantity: quantity,
                minQuantity: minQuantity,
                maxQuantity: item.maxQty.toInt(),
                onChanged: ref.read(provider.notifier).setQuantity,
              ),
            ],
          ),
          if (kitchen == null)
            FeastPrimaryButton(
                title: s.chooseKitchen, onPressed: onChooseKitchen)
          else if (kitchen.isComplete(selected))
            FeastPrimaryButton(
              title: _isEditing ? s.saveFeastOptions : s.addToCart,
              onPressed: () => _onSave(context, ref, kitchen, quantity),
            )
          else
            FeastPrimaryButton(
              title: s.chooseRequiredOptions(
                  kitchen.selectedCount(selected), kitchen.options.length),
              onPressed: null,
            ),
        ],
      ),
    );
  }
}
