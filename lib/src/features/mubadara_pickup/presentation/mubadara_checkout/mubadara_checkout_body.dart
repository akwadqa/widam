import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../generated/l10n.dart';
import '../../../../common_widgets/app_loading_dialog.dart';
import '../../../../common_widgets/app_shimmer.dart';
import '../../../../common_widgets/banner/app_banner.dart';
import '../../../../common_widgets/banner/app_banner_dialog.dart';
import '../../../../theme/app_colors.dart';
import '../../../../theme/app_text_styles.dart';
import '../../../cart/application/cart_service.dart';
import '../../../cart/domain/cart/cart.dart';
import '../../../cart/domain/cart/fulfilment/fulfilment.dart';
import '../../../cart/domain/cart/fulfilment/fulfilment_notice.dart';
import '../../../cart/domain/cart/pickup/pickup.dart';
import '../../../cart/presentation/cart_body/cart_controller.dart';
import '../utils/mubadara_pickup_errors.dart';
import 'mubadara_checkout_controller.dart';
import 'widgets/mubadara_checkout_bottom_bar.dart';
import 'widgets/mubadara_checkout_collector.dart';
import 'widgets/mubadara_checkout_delivery_section.dart';
import 'widgets/mubadara_checkout_header.dart';
import 'widgets/mubadara_checkout_line_qids.dart';
import 'widgets/mubadara_checkout_method_selector.dart';
import 'widgets/mubadara_checkout_payment.dart';
import 'widgets/mubadara_checkout_pickup_points.dart';
import 'widgets/mubadara_checkout_pickup_slots.dart';
import 'widgets/mubadara_checkout_summary.dart';

/// Checkout of a Mubadara cart whose `fulfilment` block lets the customer
/// choose delivery or pickup.
class MubadaraCheckoutBody extends ConsumerWidget {
  const MubadaraCheckoutBody({super.key});

  static const EdgeInsets _pagePadding = EdgeInsets.fromLTRB(16, 8, 16, 24);
  static const double _sectionGap = 24;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(
      mubadaraCheckoutControllerProvider.select((state) => state.cartUpdate),
      (previous, next) => AppLoadingDialog.handleAction(
        context,
        previous,
        next,
        onError: (error, stackTrace) => showAppBannerDialog(context,
            localizedPickupErrorMessage(error, S.of(context)), stackTrace),
      ),
    );
    ref.listen(
      mubadaraCheckoutControllerProvider.select((state) => state.notices),
      (previous, next) {
        if (next.isEmpty || next == previous) return;
        _showNotices(context, next);
      },
    );
    final cartAsync = ref.watch(cartControllerProvider);
    // Keep the page while the cart reloads; the loading dialog covers it.
    final cart = cartAsync.value;
    if (cart != null) return _CheckoutContent(cart: cart);
    if (cartAsync case AsyncError(:final error, :final stackTrace)) {
      return AppBanner(message: error.toString(), stackTrace: stackTrace);
    }
    if (cartAsync.isLoading) return const _CheckoutSkeleton();
    return Center(child: Text(S.of(context).yourCartIsEmpty));
  }

  static void _showNotices(
      BuildContext context, List<FulfilmentNotice> notices) {
    final s = S.of(context);
    final messages = [
      for (final notice in notices)
        switch (notice.noticeCode) {
          FulfilmentNoticeCode.pickupPointCleared => s.noticePickupPointCleared,
          FulfilmentNoticeCode.timeSlotChanged => s.noticeTimeSlotChanged,
          null => notice.message,
        },
    ].nonNulls;
    if (messages.isEmpty) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(messages.join('\n'))),
    );
  }
}

class _CheckoutContent extends ConsumerWidget {
  const _CheckoutContent({required this.cart});

  final Cart cart;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fulfilment = cart.fulfilment;
    final isPickup = fulfilment?.isPickup ?? false;
    final items = getAllCartItems(cart.cartContent);
    final rowsMissingQid = fulfilment?.rowsMissingQid ?? const <String>[];
    final itemsMissingQid = [
      for (final item in items)
        if (rowsMissingQid.contains(item.row)) item,
    ];
    const gap = SizedBox(height: MubadaraCheckoutBody._sectionGap);
    return Column(
      children: [
        Expanded(
          child: Stack(
            children: [
              const MubadaraCheckoutHeaderBackground(),
              SafeArea(
                bottom: false,
                child: ListView(
                  padding: MubadaraCheckoutBody._pagePadding,
                  children: [
                    const MubadaraCheckoutHeader(),
                    const SizedBox(height: 16),
                    const MubadaraCheckoutBanner(),
                    gap,
                    if (fulfilment != null) ...[
                      MubadaraCheckoutMethodSelector(fulfilment: fulfilment),
                      gap,
                    ],
                    if (isPickup && fulfilment != null) ...[
                      MubadaraCheckoutPickupPoints(fulfilment: fulfilment),
                      gap,
                      MubadaraCheckoutPickupSlots(
                        fulfilment: fulfilment,
                        pickupPointName: _pickupPointName(ref, fulfilment),
                      ),
                      gap,
                      MubadaraCheckoutCollector(
                          collector: fulfilment.collector),
                      gap,
                    ] else ...[
                      MubadaraCheckoutDeliverySection(cart: cart),
                      gap,
                    ],
                    if (itemsMissingQid.isNotEmpty) ...[
                      MubadaraCheckoutLineQids(items: itemsMissingQid),
                      gap,
                    ],
                    MubadaraCheckoutPayment(cart: cart),
                    gap,
                    MubadaraCheckoutSummary(cart: cart),
                    gap,
                    MubadaraCheckoutReview(
                        items: items, currency: cart.currency),
                  ],
                ),
              ),
            ],
          ),
        ),
        MubadaraCheckoutBottomBar(cart: cart),
      ],
    );
  }

  /// The chosen point's name, from the points list or the cart's pickup group.
  String? _pickupPointName(WidgetRef ref, Fulfilment fulfilment) {
    final pickupPointId = fulfilment.pickupPointId;
    if (pickupPointId == null) return null;
    final points = ref
        .watch(mubadaraCheckoutControllerProvider
            .select((state) => state.pickupPoints))
        .asData
        ?.value;
    final fromPoints = points?.eligible
        .where((point) => point.pickupPointId == pickupPointId)
        .firstOrNull
        ?.pickupPointName;
    if (fromPoints != null) return fromPoints;
    final content = cart.cartContent;
    return content is List<Pickup>
        ? content.firstOrNull?.pickupPointName
        : null;
  }
}

class _CheckoutSkeleton extends StatelessWidget {
  const _CheckoutSkeleton();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: MubadaraCheckoutBody._pagePadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const MubadaraCheckoutHeader(),
            const SizedBox(height: 16),
            AppShimmer(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const AppSkeletonBox(height: 72, radius: 22),
                  const SizedBox(height: MubadaraCheckoutBody._sectionGap),
                  Text(S.of(context).fulfilmentMethod,
                      style: AppTextStyles.bold17
                          .copyWith(color: AppColors.navyBlue)),
                  const SizedBox(height: 12),
                  const Row(
                    children: [
                      Expanded(child: AppSkeletonBox(height: 96, radius: 20)),
                      SizedBox(width: 12),
                      Expanded(child: AppSkeletonBox(height: 96, radius: 20)),
                    ],
                  ),
                  const SizedBox(height: MubadaraCheckoutBody._sectionGap),
                  const AppSkeletonBox(height: 74, radius: 18),
                  const SizedBox(height: 8),
                  const AppSkeletonBox(height: 74, radius: 18),
                  const SizedBox(height: MubadaraCheckoutBody._sectionGap),
                  const AppSkeletonBox(height: 64, radius: 18),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
