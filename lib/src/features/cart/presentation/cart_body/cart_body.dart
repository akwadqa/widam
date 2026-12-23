import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_vibrate/flutter_vibrate.dart';
import 'package:widam/src/common_widgets/banner/app_banner_dialog.dart';
import 'package:widam/src/features/cart/application/cart_service.dart';
import 'package:widam/src/features/cart/domain/cart/cart.dart';
import 'package:widam/src/features/cart/domain/cart/pickup/pickup.dart';
import 'package:widam/src/features/cart/presentation/cart_banner/cart_banner.dart';
import 'package:widam/src/features/cart/presentation/cart_body/pickup_image.dart';
import 'package:widam/src/features/cart/presentation/cart_body/switch_container.dart';
import 'package:widam/src/features/recommendations/presentation/recently_viewd/recently_viewd.dart';
import 'package:widam/src/global_providers/global_providers.dart';
import '../../../../common_widgets/app_stacked_loading_indicator.dart';
import '../../../../common_widgets/total_container.dart';
import '../../../../../generated/l10n.dart';
import '../../../../common_widgets/banner/app_banner.dart';
import '../../../../common_widgets/forward_submit_button.dart';
import '../../../../utils/utils.dart';
import '../../../addresses/application/local_location_info.dart';
import '../../../addresses/domain/address/address.dart';
import '../../../addresses/presentation/addresses/addresses_selector/addresses_selector.dart';
import '../../../addresses/presentation/maps/address_selector_button/address_selector_button_controller.dart';
import '../../../recommendations/presentation/similar_items/similar_items.dart';
import '../../domain/cart/cart_content.dart';
import 'custom_delivery_container.dart';
import 'pickup_list.dart';
import 'widgets/cart_minimum_order.dart';
import 'widgets/cart_skeleton.dart';
import 'widgets/cart_slot_line.dart';
import 'widgets/cart_summary.dart';
import '../../../mubadara_pickup/presentation/mubadara_checkout/widgets/mubadara_checkout_header.dart';
import '../../../../routing/app_router.gr.dart';
import '../../../auth/application/user_data_provider.dart';
import 'cart_controller.dart';

class CartBody extends ConsumerWidget {
  const CartBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoggedIn = ref.watch(userDataProvider) != null;
    return Stack(
      children: [
        const MubadaraCheckoutHeaderBackground(),
        SafeArea(
          bottom: false,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                child: MubadaraCheckoutHeader(
                  title: S.of(context).cart,
                  onBack: () => context.tabsRouter.setActiveIndex(0),
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: isLoggedIn
                    ? const AuthenticatedCart()
                    : const UnAthenticatedCart(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class UnAthenticatedCart extends ConsumerWidget {
  const UnAthenticatedCart({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return CartBanner(
      title: S.of(context).cartUnathorizedDesc,
      buttonText: S.of(context).loginOrRegister,
      onPressed: () async {
        final loginSuccess = await context.pushRoute(const LoginScreen());
        if (loginSuccess == true) {
          // User just logged in, refresh cart
          ref.invalidate(cartControllerProvider);
        }
      },
    );
  }
}

class AuthenticatedCart extends ConsumerWidget {
  const AuthenticatedCart({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(userDataProvider, (previous, next) {
      if (previous == null && next != null) {
        // User just logged in
        ref.invalidate(cartControllerProvider);
      }
    });
    final cartAsync = ref.watch(cartControllerProvider);
    return cartAsync.when(
      data: (cart) {
        if (cart == null) {
          return CartBanner(
              title: S.of(context).yourCartIsEmpty,
              subtitle: S.of(context).cartEmptyDesc,
              buttonText: S.of(context).returnToShop,
              onPressed: () => context.tabsRouter.setActiveIndex(0));
        }
        return _NonEmptyCart(cart: cart);
      },
      error: (error, stack) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Center(
            child: AppBanner(message: error.toString(), stackTrace: stack)),
      ),
      loading: () => const CartSkeleton(),
    );
  }
}

final mergedOnceProvider = StateProvider<bool>((ref) => false);

class _NonEmptyCart extends ConsumerWidget {
  const _NonEmptyCart({required this.cart});
  final Cart cart;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(updateCartProvider, (previous, next) {
      if (next is AsyncData<bool>) {
        final ok = next.value == true;

        // Detect last action by the arguments you passed to updateCart
        // Easiest: expose the last intent in your notifier, or simpler:
        // wrap calls below to set the flag right after a successful await.

        // We'll han
      }
      if (next is AsyncError) {
        showAppBannerDialog(context, next.error.toString(), next.stackTrace);
      }
    });

    final normalDelivery =
        (cart.pickup != 1) ? cart.cartContent.normalDelivery : null;
    final preOrderDelivery =
        (cart.pickup != 1) ? cart.cartContent.preOrderDelivery : null;
    final pickupDelivery =
        (cart.pickup != 1) ? cart.cartContent.pickupDelivery : null;

    final expressDelivery =
        (cart.pickup != 1) ? cart.cartContent.expressDelivery : null;

    final feastDelivery =
        (cart.pickup != 1) ? cart.cartContent.feastDelivery : null;
    // Neither kind of cart takes other products.
    final canSuggestItems = cart.mubadara != 1 && cart.feast != 1;

    final hasNormal = normalDelivery != null;
    final hasPreOrder = preOrderDelivery != null;
    final hasExpress = expressDelivery != null;
    final hasPickup = pickupDelivery != null;
    final isSplit = hasExpress || hasPickup;
    // Option A: if you have a list of items
// final normalItemCount = hasNormal
//     ? normalDelivery!.websiteItems
//         .fold<int>(0, (sum, it) => sum + (it.quantity ?? 1))
//     : 0;

// Option B (if your model already exposes a count):
// final normalItemCount = normalDelivery?.itemsCount ?? 0;
    final mergedOnce = ref.watch(mergedOnceProvider);
// count items if you also want to require > 1:
    final normalItemCount =
        hasNormal ? (normalDelivery!.websiteItems as List).length : 0;

    Future<void> refreshCart(WidgetRef ref) async {
      ref.invalidate(cartControllerProvider);
      await ref.read(cartControllerProvider.future);
    }

    final isUpdating = ref.watch(updateCartProvider).isLoading;
    final hasOneGroup = [
          hasNormal,
          hasPreOrder,
          hasExpress,
          hasPickup,
          feastDelivery != null
        ].where((e) => e)
            .length ==
        1;

    return Column(
      children: [
        Expanded(
          child: RefreshIndicator(
            onRefresh: () => refreshCart(ref),
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                  sliver: SliverMainAxisGroup(slivers: [
                    if (canSuggestItems) ...[
                      SliverToBoxAdapter(
                        child: SimiliarItems(quotationId: cart.quotationId),
                      ),
                      const SliverToBoxAdapter(child: SizedBox(height: 20.0)),
                    ],
                    if ((hasNormal || hasPreOrder) && isSplit) ...[
                      SliverToBoxAdapter(
                          child: AppStackedLoadingIndicator(
                        isLoading: isUpdating,
                        child: SwitchContainer(
                          description: S.of(context).mergeDescription,
                          title: S.of(context).merge,
                          onPressed: () async {
                            final ok = await ref
                                .read(updateCartProvider.notifier)
                                .updateCart(
                                    express: false, expressPickup: false);
                            if (ok) {
                              // after merging (now normal-only), allow showing Split
                              ref.read(mergedOnceProvider.notifier).state =
                                  true;
                            }
                          },
                        ),
                      )),
                      const SliverToBoxAdapter(child: SizedBox(height: 16.0))
                    ] else if ((hasNormal || hasPreOrder) &&
                        !isSplit &&
                        mergedOnce) ...[
                      SliverToBoxAdapter(
                          child: AppStackedLoadingIndicator(
                        isLoading: isUpdating,
                        child: SwitchContainer(
                            title: S.of(context).split,
                            description: S.of(context).splitDescription,
                            onPressed: () async {
                              final ok = await ref
                                  .read(updateCartProvider.notifier)
                                  .updateCart(
                                      express: true, expressPickup: true);
                              if (ok) {
                                ref.invalidate(
                                    cartControllerProvider); // refresh cart data
                              }
                            }
                            //  ref
                            //     .read(updateCartProvider.notifier)
                            //     .updateCart(express: true, expressPickup: true),
                            ),
                      )),
                      const SliverToBoxAdapter(child: SizedBox(height: 16.0))
                    ],
                    if (cart.pickup == 1)
                      PickupList(cart: cart)
                    else
                      SliverList.list(children: [
                        if (feastDelivery != null)
                          CustomDeliveryContainer(
                              deliveryType: feastDelivery,
                              currency: cart.currency,
                              isOnlyGroup: hasOneGroup,
                              total: feastDelivery.subTotal),
                        if (normalDelivery != null)
                          CustomDeliveryContainer(
                              deliveryType: normalDelivery,
                              currency: cart.currency,
                              isOnlyGroup: hasOneGroup,
                              total: normalDelivery.subTotal),
                        if (hasNormal && hasPreOrder)
                          const SizedBox(height: 24),
                        if (preOrderDelivery != null)
                          CustomDeliveryContainer(
                              deliveryType: preOrderDelivery,
                              currency: cart.currency,
                              total: preOrderDelivery.subTotal),
                        if ((hasNormal || hasPreOrder) && isSplit)
                          const SizedBox(height: 24),
                        if (hasExpress)
                          CustomDeliveryContainer(
                              header: AppStackedLoadingIndicator(
                                isLoading: isUpdating,
                                child: SwitchContainer(
                                  title: S.of(context).pickup,
                                  description: S.of(context).pickupDescription,
                                  onPressed: () => ref
                                      .read(updateCartProvider.notifier)
                                      .updateCart(
                                          express: false, expressPickup: true),
                                ),
                              ),
                              deliveryType: expressDelivery,
                              total: expressDelivery.subTotal,
                              timeSlotWidget: CartSlotLine(
                                  text: S.of(context).asSoonAsPossible),
                              currency: cart.currency),
                        if (hasExpress && hasPickup) const SizedBox(height: 24),
                        if (hasPickup)
                          CustomDeliveryContainer(
                              header: AppStackedLoadingIndicator(
                                isLoading: isUpdating,
                                child: SwitchContainer(
                                  title: S.of(context).express,
                                  description: S.of(context).expressDescription,
                                  onPressed: () => ref
                                      .read(updateCartProvider.notifier)
                                      .updateCart(
                                          express: true, expressPickup: false),
                                ),
                              ),
                              title: pickupDelivery
                                  .websiteItems.first.warehouse?.warehouseName ??
                                  '',
                              deliveryType: pickupDelivery,
                              total: pickupDelivery.subTotal,
                              currency: cart.currency,
                              timeSlotWidget: Align(
                                alignment: AlignmentDirectional.centerStart,
                                child: PickupMapImage(
                                  latitude: pickupDelivery.coordinates.latitude,
                                  longitude:
                                      pickupDelivery.coordinates.longitude,
                                ),
                              )),
                      ]),
                    const SliverToBoxAdapter(child: SizedBox(height: 20)),
                    SliverToBoxAdapter(child: CartSummary(cart: cart)),
                    if (canSuggestItems) ...[
                      const SliverToBoxAdapter(child: SizedBox(height: 20.0)),
                      SliverToBoxAdapter(
                          child: RecentlyViewd(quotationId: cart.quotationId)),
                    ],
                  ]),
                ),
              ],
            ),
          ),
        ),
        TotalContainer(
          cart: cart,
          orderTotal: cart.total,
          header: cart.orderTotal.remainderAmount > 0
              ? CartMinimumOrder(cart: cart)
              : null,
          button: ForwardSubmitButton(
            title: S.of(context).continueToCheckout,
            onPressed: cart.orderTotal.remainderAmount > 0
                ? null
                : () {
                    if (ref.read(canVibrateProvider).requireValue) {
                      Vibrate.feedback(FeedbackType.light);
                    }
                    _handleCartLogic(cart, context, ref);
                  },
          ),
        ),
      ],
    );
  }

  void _handleCartLogic(Cart cart, BuildContext context, WidgetRef ref) {
    final content = cart.cartContent;

    if (content is CartContent) {
      if (hasUnavailableItems(content)) {
        showUnAvailableItems(context, content);
        return;
      }

      if (cart.shippingAddressDetails == null) {
        showAdaptiveModalBottomSheet<Address?>(
          context: context,
          builder: (context) => const AddressesSelector(),
        ).then((address) {
          if (address != null) {
            ref
                .read(updateCartProvider.notifier)
                .updateCart(
                  shippingAddressId: address.addressId,
                )
                .then((value) {
              if (value) {
                final localWarehouseId =
                    ref.read(localLocationInfoProvider).warehouseId;
                if (localWarehouseId != address.warehouse?.warehouseId) {
                  ref
                      .read(addressSelectorButtonControllerProvider.notifier)
                      .onAddressSelected(address);
                }
                context.pushRoute(const CheckoutScreen());
              }
            });
          }
        });
        return;
      }

      context.pushRoute(const CheckoutScreen());
    } else if (content is List<Pickup>) {
      // For pickup carts (no shipping address needed)
      context.pushRoute(const CheckoutScreen());
    }
  }

  // void _handleCartLogic(Cart cart, BuildContext context, WidgetRef ref) {
  //   if (cart.cartContent is CartContent) {
  //     final cartContent = cart.cartContent as CartContent;

  //     if (hasUnavailableItems(cartContent)) {
  //       showUnAvailableItems(context);
  //     } else if (cart.shippingAddressDetails == null) {
  //       showAdaptiveModalBottomSheet<Address?>(
  //         context: context,
  //         builder: (context) => const AddressesSelector(),
  //       ).then((address) {
  //         if (address != null) {
  //           ref
  //               .read(updateCartProvider.notifier)
  //               .updateCart(
  //                 shippingAddressId: address.addressId,
  //               )
  //               .then((value) {
  //             if (value) {
  //               final localWarehouseId =
  //                   ref.read(localLocationInfoProvider).warehouseId;
  //               if (localWarehouseId != address.warehouse?.warehouseId) {
  //                 ref
  //                     .read(addressSelectorButtonControllerProvider.notifier)
  //                     .onAddressSelected(address);
  //               }
  //               context.pushRoute(const CheckoutScreen());
  //             }
  //           });
  //         }
  //       });
  //     } else {
  //       debugPrint('proceed to checkout');
  //       // Navigator.pushNamed(context, CheckoutScreen.name);
  //   // Navigator.of(context).push(MaterialPageRoute(builder: (context) => CheckoutBody()));
  //               // context.pushRoute(const CheckoutScreen());

  //       // context.router.push(CheckoutScreen());
  //       context.pushRoute(const CheckoutScreen());
  //     }
  //   }else if(cart.cartContent is List<Pickup>){
  //     final cartContent = cart.cartContent as List<Pickup>;
  //     final cc=cartContent.first;
  //       debugPrint('proceed to cartContent$cc');

  //   }
  // }
}
