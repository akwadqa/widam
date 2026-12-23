import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_vibrate/flutter_vibrate.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../global_providers/global_providers.dart';
import '../../../../../routing/app_router.gr.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../../auth/application/user_data_provider.dart';
import '../../../../feast/presentation/cart_conflict_sheet/cart_conflict_sheet.dart';
import '../../../../mubadara_pickup/presentation/mubadara_checkout/widgets/mubadara_checkout_bottom_bar.dart';
import '../../../domain/item_details/item_details.dart';
import '../../item_details/item_details_body/pickup_points_form_field/selected_pickup_point_controller.dart';
import '../../item_details/item_details_body/quantity_form_field.dart';
import '../../item_details/product_options_form_key_provider.dart';
import '../mubadara_item_controller.dart';
import '../mubadara_item_state.dart';
import '../utils/mubadara_item_details_x.dart';

/// The total, what is still missing, and the add-to-cart button.
class MubadaraItemBottomBar extends ConsumerWidget {
  const MubadaraItemBottomBar({
    super.key,
    required this.item,
    required this.isLoading,
    this.attributionToken,
  });

  final ItemDetails item;

  /// Whether another variant is loading.
  final bool isLoading;
  final String? attributionToken;

  /// How much of the screen width the total may take from the button.
  static const double _maxTotalWidth = 0.45;

  /// The first thing the customer still has to fill in, or `null`.
  String? _missingMessage(
      MubadaraItemState state, String? pickupPointId, S s) {
    final variant = item.unselectedVariant;
    if (variant != null) return s.chooseOption(variant.attributeTitle);
    if (item.pickupPoints != null && pickupPointId == null) {
      return s.pickupPointsValidationMsg;
    }
    if (item.requiresQid) {
      if (!state.isQidComplete) return s.missingQidNumber;
      if (state.qidPhoto == null) return s.missingQidPhoto;
    }
    return null;
  }

  Future<void> _onAddToCart(BuildContext context, WidgetRef ref) async {
    if (ref.read(userDataProvider) == null) {
      context.pushRoute(const LoginScreen());
      return;
    }
    final optionsForm = ref.read(productOptionsFormKeyProvider).currentState;
    if (!(optionsForm?.validate() ?? true)) {
      Scrollable.ensureVisible(optionsForm!.context,
          duration: const Duration(milliseconds: 300));
      return;
    }
    if (!await confirmCartAccepts(context, ref, isFeast: false)) return;
    if (!context.mounted) return;
    if (ref.read(canVibrateProvider).value ?? false) {
      Vibrate.feedback(FeedbackType.heavy);
    }
    ref
        .read(mubadaraItemControllerProvider.notifier)
        .addToCart(item, attributionToken: attributionToken);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = S.of(context);
    final quantity = ref.watch(quantityProvider);
    final missingMessage = _missingMessage(
      ref.watch(mubadaraItemControllerProvider),
      ref.watch(selectedPickupPointControllerProvider),
      s,
    );
    final isReady = missingMessage == null && !isLoading;
    final options = item.selectedValues.map((v) => v.valueTitle).join(' · ');
    final summary = [
      options.isEmpty ? '${s.quantity} $quantity' : '$options × $quantity',
      if (item.hasSlaughterFee) s.includingFee(item.slaughterFeeTitle(s)),
    ].join(' · ');

    return MubadaraBottomBarContainer(
      missingMessage: missingMessage,
      child: Row(
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(
                maxWidth: MediaQuery.sizeOf(context).width * _maxTotalWidth),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(summary,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.medium11
                        .copyWith(color: AppColors.slateGray)),
                Text(
                  '${formatMubadaraAmount(item.unitTotal * quantity)} ${item.currencyLabel(s)}',
                  style:
                      AppTextStyles.heavy19.copyWith(color: AppColors.navyBlue),
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: SizedBox(
              height: 54,
              child: FilledButton.icon(
                onPressed: isReady ? () => _onAddToCart(context, ref) : null,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.navyBlue,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: AppColors.mistGray,
                  disabledForegroundColor: AppColors.steelGray,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
                icon: isReady
                    ? const Icon(Icons.shopping_cart_outlined, size: 20)
                    : null,
                label: Text(s.addToCart, style: AppTextStyles.bold16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
