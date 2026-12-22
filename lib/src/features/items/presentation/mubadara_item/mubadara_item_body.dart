import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../common_widgets/app_loading_dialog.dart';
import '../../../../common_widgets/app_stacked_loading_indicator.dart';
import '../../../../common_widgets/banner/app_banner.dart';
import '../../../../common_widgets/banner/app_banner_dialog.dart';
import '../../../cart/presentation/cart_item_added_dialog/go_to_cart_controller.dart';
import '../../../mubadara_pickup/presentation/mubadara_checkout/widgets/mubadara_checkout_section.dart';
import '../../application/item_details_service.dart';
import '../../domain/item_details/item_details.dart';
import '../item_details/item_details_body/pickup_points_form_field/pickup_points_form_field.dart';
import '../item_details/item_details_body/quantity_form_field.dart';
import '../item_details/item_details_controller.dart';
import '../item_details/product_option_section.dart';
import 'mubadara_item_controller.dart';
import 'utils/mubadara_item_details_x.dart';
import 'widgets/mubadara_item_bottom_bar.dart';
import 'widgets/mubadara_item_description.dart';
import 'widgets/mubadara_item_facts.dart';
import 'widgets/mubadara_item_header.dart';
import 'widgets/mubadara_item_info.dart';
import 'widgets/mubadara_item_qid_section.dart';
import 'widgets/mubadara_item_skeleton.dart';
import 'widgets/mubadara_item_slaughter_fee.dart';
import 'widgets/mubadara_item_variants.dart';

/// The details page of an item sold through a Mubadara (initiative).
class MubadaraItemBody extends ConsumerWidget {
  const MubadaraItemBody({super.key, this.attributionToken});

  final String? attributionToken;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(
      mubadaraItemControllerProvider.select((state) => state.addToCart),
      (previous, next) => AppLoadingDialog.handleAction(
        context,
        previous,
        next,
        onError: (error, stackTrace) =>
            showAppBannerDialog(context, error.toString(), stackTrace),
        onSuccess: () {
          context.maybePop();
          ref.read(goToTabControllerProvider.notifier).showCartDialog();
        },
      ),
    );
    ref.listen(itemDetailsControllerProvider, (previous, next) {
      final error = next.value?.onVariantsChangeError;
      if (error != null && error != previous?.value?.onVariantsChangeError) {
        showAppBannerDialog(context, error.error.toString(), error.stackTrace);
      }
    });

    return ref.watch(itemDetailsControllerProvider).when(
          data: (data) => data == null
              ? const MubadaraItemSkeleton()
              : _MubadaraItemContent(
                  data: data, attributionToken: attributionToken),
          error: (error, stackTrace) => Center(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child:
                  AppBanner(message: error.toString(), stackTrace: stackTrace),
            ),
          ),
          loading: () => const MubadaraItemSkeleton(),
        );
  }
}

class _MubadaraItemContent extends ConsumerStatefulWidget {
  const _MubadaraItemContent({required this.data, this.attributionToken});

  final ItemDetailsData data;
  final String? attributionToken;

  @override
  ConsumerState<_MubadaraItemContent> createState() =>
      _MubadaraItemContentState();
}

class _MubadaraItemContentState extends ConsumerState<_MubadaraItemContent> {
  static const double _sectionGap = 24;

  ItemDetails get _item => widget.data.itemDetails;

  @override
  void initState() {
    super.initState();
    Future(() {
      if (!mounted) return;
      ref.read(quantityProvider.notifier).state = _item.minQty.toInt();
    });
  }

  @override
  Widget build(BuildContext context) {
    final item = _item;
    final variants = item.attributeVariants ?? const [];
    final pickupPoints = item.pickupPoints;
    final productOptions = item.productOptions ?? const [];
    final sections = [
      MubadaraItemInfo(item: item),
      if (item.websiteSpecifications.isNotEmpty)
        MubadaraItemFacts(specifications: item.websiteSpecifications),
      if (variants.isNotEmpty)
        AppStackedLoadingIndicator(
          isLoading: widget.data.isLoading,
          child: MubadaraItemVariants(
            variants: variants,
            selectedItemId: item.websiteItemId,
            onSelected: (itemId) => ref
                .read(itemDetailsControllerProvider.notifier)
                .onVariantsChange(itemId),
          ),
        ),
      if (item.hasSlaughterFee) MubadaraItemSlaughterFee(item: item),
      if (item.shortDescription.trim().isNotEmpty)
        MubadaraItemDescription(text: item.shortDescription.trim()),
      if (pickupPoints != null)
        MubadaraCheckoutSection(
          title: pickupPoints.label,
          isRequired: true,
          child: PickupPointsFormField(itemDetails: item),
        ),
      if (item.requiresQid) const MubadaraItemQidSection(),
    ];

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                MubadaraItemHeader(item: item),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 20, 16, _sectionGap),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final (index, section) in sections.indexed) ...[
                        if (index > 0) const SizedBox(height: _sectionGap),
                        section,
                      ],
                    ],
                  ),
                ),
                if (productOptions.isNotEmpty)
                  ProductOptionsSection(productOptions: productOptions),
              ],
            ),
          ),
        ),
        KeyboardVisibilityBuilder(
          builder: (context, isKeyboardVisible) => isKeyboardVisible
              ? const SizedBox.shrink()
              : MubadaraItemBottomBar(
                  item: item,
                  isLoading: widget.data.isLoading,
                  attributionToken: widget.attributionToken,
                ),
        ),
      ],
    );
  }
}
