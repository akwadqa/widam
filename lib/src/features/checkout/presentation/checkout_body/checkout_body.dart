import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../generated/l10n.dart';
import '../../../../common_widgets/banner/app_banner.dart';
import '../../../../common_widgets/total_container.dart';
import '../../../../theme/app_colors.dart';
import '../../../../theme/app_text_styles.dart';
import '../../../../utils/utils.dart';
import '../../../addresses/application/local_location_info.dart';
import '../../../addresses/domain/address/address.dart';
import '../../../addresses/presentation/addresses/addresses_selector/addresses_selector.dart';
import '../../../addresses/presentation/maps/address_selector_button/address_selector_button_controller.dart';
import '../../../cart/application/cart_service.dart';
import '../../../cart/domain/cart/cart.dart';
import '../../../cart/domain/cart/cart_content.dart';
import '../../../cart/domain/cart/delivery_type.dart';
import '../../../cart/presentation/cart_body/cart_controller.dart';
import '../../../mubadara_pickup/presentation/mubadara_checkout/widgets/mubadara_checkout_address_card.dart';
import '../../../mubadara_pickup/presentation/mubadara_checkout/widgets/mubadara_checkout_header.dart';
import '../../../mubadara_pickup/presentation/mubadara_checkout/widgets/mubadara_checkout_page.dart';
import '../../../mubadara_pickup/presentation/mubadara_checkout/widgets/mubadara_checkout_payment.dart';
import '../../../mubadara_pickup/presentation/mubadara_checkout/widgets/mubadara_checkout_section.dart';
import '../../../mubadara_pickup/presentation/mubadara_checkout/widgets/mubadara_checkout_summary.dart';
// import '../../../payment_methods/domain/payment_methods_data/payment_method.dart';
import '../../../payment_methods/presentation/payment_method_selector/payment_method_selector.dart';
import '../../../time_slots/domain/geofence_details/time_slot.dart';
import '../../../time_slots/presentation/time_slots_selector/time_slots_selector.dart';
import 'checkout_button.dart';
import 'checkout_coupon.dart';
import 'checkout_skeleton.dart';
import 'checkout_slot_section.dart';
import 'delivery_container.dart';
import 'delivery_type_x.dart';

class CheckoutBody extends ConsumerStatefulWidget {
  const CheckoutBody({super.key});

  @override
  ConsumerState<CheckoutBody> createState() => _CheckoutBodyState();
}

class _CheckoutBodyState extends ConsumerState<CheckoutBody> {
  @override
  void initState() {
    super.initState();
    Future(() async {
      final cart = ref.read(cartControllerProvider).asData?.value;
      final deliveryTypes = getAllDeliveryTypes(cart?.cartContent);
      final isExpress = deliveryTypes.any((d) => d.isExpress);
      // A single group picks its slot on the page itself.
      if (deliveryTypes.length > 1 && !isExpress) {
        // Show time selector ONCE, based on the first deliveryType
        final result =
            await _showTimeSlotsSelector(context, deliveryTypes.first);

        if (result != null) {
          // Update cart for each deliveryType using the same timeSlot and deliveryDate
          for (final deliveryType in deliveryTypes) {
            await ref.read(updateCartProvider.notifier).updateCart(
                  pickupPointId: deliveryType.slotPickupPointId,
                  timeSlot: result.timeSlot.timeSlotId,
                  deliveryDate: result.deliveryDate,
                );
          }
        }
      }
    });
  }

  Future<({TimeSlot timeSlot, String deliveryDate})?> _showTimeSlotsSelector(
    BuildContext context,
    DeliveryType deliveryType,
  ) async {
    return await showAdaptiveModalBottomSheet<
        ({TimeSlot timeSlot, String deliveryDate})?>(
      context: context,
      builder: (_) => TimeSlotsSelector(
        deleiveryMethodId: deliveryType.deliveryMethodId,
        initialDate: deliveryType.deliveryDate?.date,
        initialTimeSlot: deliveryType.timeSlot,
      ),
    );
  }

  void _showPaymentMethodSelector(BuildContext context) {
    final cart = ref.read(cartControllerProvider).asData?.value;
    final content = cart?.cartContent;

    showAdaptiveModalBottomSheet<(bool, String, String?)?>(
      context: context,
      builder: (_) => PaymentMethodSelector(
        isMubadara: cart?.mubadara == 1,
        isFeast: cart?.feast == 1,
        selectedPaymentMethodId: cart?.paymentMethod?.paymentMethodId,
        selectedPaymentTokenId: cart?.savedCard?.paymentTokenId,
        hasMoreDeliveryMethods: (content is CartContent &&
            (content.expressDelivery != null ||
                content.pickupDelivery != null)),
      ),
    ).then((paymentData) {
      if (paymentData != null) {
        ref.read(updateCartProvider.notifier).updateCart(
              useWalletBalance: paymentData.$1 ? 1 : 0,
              paymentMethodId: paymentData.$2,
              paymentTokenId: paymentData.$3,
              paymentToken: paymentData.$3 != null ? 1 : null,
            );
      }
    });
  }

  void _changeAddress(Cart cart) {
    showAdaptiveModalBottomSheet<Address?>(
      context: context,
      builder: (_) => const AddressesSelector(),
    ).then((address) {
      if (address != null) {
        ref
            .read(updateCartProvider.notifier)
            .updateCart(
              shippingAddressId: address.addressId,
            )
            .then((success) {
          if (success && mounted) {
            final warehouseId = ref.read(localLocationInfoProvider).warehouseId;
            if (warehouseId != address.warehouse?.warehouseId) {
              ref
                  .read(addressSelectorButtonControllerProvider.notifier)
                  .onAddressSelected(address);
            }
            final deliveryTypes = getAllDeliveryTypes(cart.cartContent);
            // A single group picks its slot on the page itself.
            if (deliveryTypes.length > 1) {
              _showTimeSlotsSelector(context, deliveryTypes.first);
            }
          }
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final cartAsync = ref.watch(cartControllerProvider);

    return cartAsync.when(
      data: (cart) => cart == null
          ? MubadaraCheckoutPage(
              children: [
                const SizedBox(height: 60),
                Text(S.of(context).yourCartIsEmpty,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bold15
                        .copyWith(color: AppColors.navyBlue)),
              ],
            )
          : _buildContent(cart),
      error: (e, st) => MubadaraCheckoutPage(
          children: [AppBanner(message: e.toString(), stackTrace: st)]),
      loading: () => const MubadaraCheckoutPage(children: [CheckoutSkeleton()]),
    );
  }

  Widget _buildContent(Cart cart) {
    final deliveryTypes = getAllDeliveryTypes(cart.cartContent);
    final address = cart.shippingAddressDetails;
    final isMubadara = cart.mubadara == 1;
    final missingMessage = _missingMessage(cart);
    const gap = SizedBox(height: 24);
    return MubadaraCheckoutPage(
      bottomBar: TotalContainer(
        cart: cart,
        orderTotal: cart.grandTotal,
        missingMessage: missingMessage,
        button: CheckoutButton(
          cart: cart,
          canPlaceOrder: missingMessage != null ? false : null,
        ),
      ),
      children: [
        if (isMubadara) ...[
          const MubadaraCheckoutBanner(canChooseMethod: false),
          gap,
        ],
        if (cart.pickup != 1 && address != null) ...[
          MubadaraCheckoutSection(
            title: S.of(context).deliverTo,
            trailing: MubadaraCheckoutPillButton(
              label: S.of(context).change,
              onPressed: () => _changeAddress(cart),
            ),
            child: MubadaraCheckoutAddressCard(address: address),
          ),
          gap,
        ],
        for (final deliveryType in deliveryTypes)
          if (!deliveryType.isExpress) ...[
            CheckoutSlotSection(
              key: ValueKey((
                deliveryType.deliveryMethodId,
                deliveryType.pickupPointId,
                address?.addressId,
              )),
              deliveryType: deliveryType,
              hasGroupTitle: deliveryTypes.length > 1,
            ),
            gap,
          ],
        MubadaraCheckoutPayment(
          cart: cart,
          onChangeMethod: () => _showPaymentMethodSelector(context),
        ),
        gap,
        if (!isMubadara) ...[CheckoutCoupon(couponCode: cart.couponCode), gap],
        MubadaraCheckoutSummary(cart: cart),
        gap,
        MubadaraCheckoutSection(
          title: S.of(context).reviewYourOrder,
          child: Column(
            children: [
              for (final (index, deliveryType) in deliveryTypes.indexed)
                Padding(
                  padding: EdgeInsets.only(top: index == 0 ? 0 : 20),
                  child: DeliveryContainer(
                    currency: cart.currency,
                    deliveryType: deliveryType,
                    isMubadara: isMubadara,
                    isOnlyGroup: deliveryTypes.length == 1,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  String? _missingMessage(Cart cart) {
    final s = S.of(context);
    final paymentMethod = cart.paymentMethod;
    if (isDeliverySlotMissing(cart)) return s.missingDeliverySlot;
    if (paymentMethod == null) return s.missingPaymentMethod;
    // Suspended so that a feast can be paid by hand while testing. Restore it,
    // its import and `isFeast` in the payment method selector before release.
    // if (cart.feast == 1 && paymentMethod.isCashOnDelivery) {
    //   return s.feastOnlinePaymentOnly;
    // }
    return null;
  }
}


// OLD CHECOUT "DONOT DELETE IT"


// class CheckoutBody extends ConsumerStatefulWidget {
//   const CheckoutBody({super.key});
//   @override
//   ConsumerState<CheckoutBody> createState() => _CheckoutBodyState();
// }

// class _CheckoutBodyState extends ConsumerState<CheckoutBody> {
//   @override
//   void initState() {
//     Future(() {
//       final cart = ref.read(cartControllerProvider).asData!.value!;

//       if (hasOnlyNormalDelivery(cart)) {
//         _showTimeSlotsSelector(context, cart, ref);
//       }
//     });

//     super.initState();
//   }

//   Future<void> _showTimeSlotsSelector(
//       BuildContext context, Cart cart, WidgetRef ref) async {
//     final cartContent = cart.cartContent;

//     final deliveryMethodId = cartContent.normalDelivery!.deliveryMethodId;

//     final initialDate = cartContent.normalDelivery!.deliveryDate.date;

//     final initialTimeSlot = cartContent.normalDelivery!.timeSlot;

//     final result = await showAdaptiveModalBottomSheet<
//         ({TimeSlot timeSlot, String deliveryDate})?>(
//       context: context,
//       builder: (ctx) {
//         return TimeSlotsSelector(
//           deleiveryMethodId: deliveryMethodId,
//           initialDate: initialDate,
//           initialTimeSlot: initialTimeSlot,
//         );
//       },
//     );

//     if (result != null) {
//       ref.read(updateCartProvider.notifier).updateCart(
//             timeSlot: result.timeSlot.timeSlotId,
//             deliveryDate: result.deliveryDate,
//           );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final cartAsync = ref.watch(cartControllerProvider);
//     return cartAsync.when(
//         data: (cart) {
//           final normalDelivery =
//               (cart!.cartContent as CartContent).normalDelivery;
//           final expressDelivery =
//               (cart.cartContent as CartContent).expressDelivery;
//           final pickupDelivery =
//               (cart.cartContent as CartContent).pickupDelivery;

//           return ProviderScope(
//             overrides: [
//               updateCartProvider.overrideWith(() => UpdateCart()),
//             ],
//             child: Stack(
//               children: [
//                 Positioned.fill(
//                   child: SingleChildScrollView(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
                        // _UpdatableCartContentContainer(
                        //     cart: cart, titlesTextStyle: _textStyle()),
                        // const SizedBox(height: 20.0),
//                         Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 10.0),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(S.of(context).orderSummary,
//                                   style: _textStyle()),
//                               const SizedBox(height: 8.0),
//                               OrderSummaryContainer(cart: cart),
//                               const SizedBox(height: 20.0),
//                               Text(S.of(context).reviewYourOrder,
//                                   style: _textStyle()),
//                               const SizedBox(height: 20.0),
//                               if (normalDelivery != null &&
//                                   (expressDelivery != null ||
//                                       pickupDelivery != null)) ...[
//                                 AppStackedLoadingIndicator(
//                                   isLoading:
//                                       ref.watch(updateCartProvider).isLoading,
//                                   child: SwitchContainer(
//                                     description: S.of(context).mergeDescription,
//                                     title: S.of(context).merge,
//                                     onPressed: () => ref
//                                         .read(updateCartProvider.notifier)
//                                         .updateCart(
//                                             express: false,
//                                             expressPickup: false),
//                                   ),
//                                 ),
//                               ] else ...[
//                                 AppStackedLoadingIndicator(
//                                   isLoading:
//                                       ref.watch(updateCartProvider).isLoading,
//                                   child: SwitchContainer(
//                                     title: S.of(context).split,
//                                     description: S.of(context).splitDescription,
//                                     onPressed: () => ref
//                                         .read(updateCartProvider.notifier)
//                                         .updateCart(
//                                             express: true, expressPickup: true),
//                                   ),
//                                 ),
//                               ],
//                               const SizedBox(height: 8.0),
//                               if (cart.cartContent is CartContent) ...[
//                                 if (normalDelivery != null) ...[
//                                   DeliveryContainer(
//                                       currency: cart.currency,
//                                       deliveryType:
//                                           (cart.cartContent as CartContent)
//                                               .normalDelivery!),
//                                   const SizedBox(height: 15.0),
//                                 ],
//                                 if (expressDelivery != null) ...[
//                                   DeliveryContainer(
//                                       currency: cart.currency,
//                                       deliveryType: expressDelivery,
//                                       isExpress: true),
//                                   const SizedBox(height: 15.0),
//                                 ],
//                                 if (pickupDelivery != null) ...[
//                                   DeliveryContainer(
//                                       currency: cart.currency,
//                                       deliveryType:
//                                           (cart.cartContent as CartContent)
//                                               .pickupDelivery!,
//                                       isPickup: true),
//                                   const SizedBox(height: 15.0),
//                                 ],
//                               ] else if (cart.cartContent is List) ...[
//                                 for (final pickup
//                                     in cart.cartContent as List<Pickup>)
//                                   DeliveryContainer(
//                                       isPickup: true,
//                                       currency: cart.currency,
//                                       deliveryType: pickup.toDeliveryType()),
//                               ],
//                             ],
//                           ),
//                         ),
//                         const SizedBox(height: 150.0),
//                       ],
//                     ),
//                   ),
//                 ),
//                 Positioned(
//                     bottom: 0,
//                     left: 0,
//                     right: 0,
//                     child: TotalContainer(
//                         orderTotal: cart.grandTotal,
//                         button: CheckoutButton(cart: cart),
//                         cart: cart))
//               ],
//             ),
//           );
//         },
//         error: (error, st) =>
//             AppBanner(message: error.toString(), stackTrace: st),
//         loading: () => const FadeCircleLoadingIndicator());
//   }

//   TextStyle _textStyle() => const TextStyle(
//       fontWeight: FontWeight.bold, color: Colors.black, fontSize: 15.0);
// }

// class _UpdatableCartContentContainer extends ConsumerStatefulWidget {
//   const _UpdatableCartContentContainer(
//       {required this.cart, required this.titlesTextStyle});
//   final Cart cart;
//   final TextStyle titlesTextStyle;
//   @override
//   ConsumerState<_UpdatableCartContentContainer> createState() =>
//       _UpdatableCartContentContainerState();
// }

// class _UpdatableCartContentContainerState
//     extends ConsumerState<_UpdatableCartContentContainer> {
//   final _key = GlobalKey();

//   @override
//   Widget build(BuildContext context) {
//     return AppStackedLoadingIndicator(
//       isLoading: ref.watch(updateCartProvider).isLoading,
//       child: _UpdatableCartContent(
//         key: _key,
//         cart: widget.cart,
//         titlesTextStyle: widget.titlesTextStyle,
//       ),
//     );
//   }
// }

// class _UpdatableCartContent extends ConsumerWidget {
//   const _UpdatableCartContent(
//       {super.key, required this.cart, required this.titlesTextStyle});
//   final Cart cart;
//   final TextStyle titlesTextStyle;
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     ref.listen(updateCartProvider, (previous, next) {
//       if (next is AsyncError) {
//         showAppBannerDialog(context, next.error.toString(), next.stackTrace);
//       }
//     });
//     return Column(
//       children: [
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 10.0),
//           child: Column(
//             children: [
//               if (cart.pickup != 1) ...[
//                 const SizedBox(height: 12.0),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(S.of(context).shipTo, style: titlesTextStyle),
//                     ChangeButton(onPressed: () {
//                       showAdaptiveModalBottomSheet<Address?>(
//                               context: context,
//                               builder: (ctx) => const AddressesSelector())
//                           .then((Address? address) {
//                         if (address != null) {
//                           ref
//                               .read(updateCartProvider.notifier)
//                               .updateCart(
//                                 shippingAddressId: address.addressId,
//                               )
//                               .then((value) {
//                             if (value == true) {
//                               if (context.mounted) {
//                                 if (ref
//                                         .read(localLocationInfoProvider)
//                                         .warehouseId !=
//                                     address.warehouse?.warehouseId) {
//                                   ref
//                                       .read(
//                                           addressSelectorButtonControllerProvider
//                                               .notifier)
//                                       .onAddressSelected(address);
//                                 }
//                                 if (hasOnlyNormalDelivery(cart)) {
//                                   showAdaptiveModalBottomSheet<
//                                           ({
//                                             TimeSlot timeSlot,
//                                             String deliveryDate
//                                           })?>(
//                                       context: context,
//                                       builder: (ctx) {
//                                         return TimeSlotsSelector(
//                                           deleiveryMethodId: _getDeliveryType(
//                                                   cart.cartContent)!
//                                               .deliveryMethodId,
//                                           initialDate: _getDeliveryType(
//                                                   cart.cartContent)!
//                                               .deliveryDate
//                                               .date,
//                                           initialTimeSlot: _getDeliveryType(
//                                                   cart.cartContent)!
//                                               .timeSlot,
//                                         );
//                                       }).then((value) {
//                                     if (value != null) {
//                                       ref
//                                           .read(updateCartProvider.notifier)
//                                           .updateCart(
//                                               timeSlot:
//                                                   value.timeSlot.timeSlotId,
//                                               deliveryDate: value.deliveryDate);
//                                     }
//                                   });
//                                 }
//                               }
//                             }
//                           });
//                         }
//                       });
//                     })
//                   ],
//                 ),
//                 const SizedBox(height: 5.0),
//                 AddressCard(address: cart.shippingAddressDetails!),
//               ],
//               const SizedBox(height: 20.0),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(S.of(context).paymentMethod, style: titlesTextStyle),
//                   if (cart.paymentMethod != null)
//                     ChangeButton(
//                         onPressed: () =>
//                             _showPaymentMethodSelector(context, ref))
//                 ],
//               ),
//               const SizedBox(height: 5.0),
//               InkWell(
//                 onTap: () => _showPaymentMethodSelector(context, ref),
//                 child: _PaymentMethodCard(cart: cart),
//               ),
//               if (cart.paymentMethod?.gatewaySettings ==
//                       'CyberSource Secure Acceptance Settings' &&
//                   cart.savedCard == null) ...[
//                 const SizedBox(height: 10),
//                 const SavedCardSwitch(),
//               ]
//             ],
//           ),
//         ),
//         if (cart.mubadara != 1) ...[
//           const SizedBox(height: 20.0),
//           InkWell(
//             onTap: cart.couponCode == null
//                 ? () {
//                     showAdaptiveModalBottomSheet<String?>(
//                             context: context,
//                             builder: (context) => const CouponCodeSelector())
//                         .then((couponCodeId) {
//                       if (couponCodeId != null) {
//                         ref
//                             .read(updateCartProvider.notifier)
//                             .updateCart(couponCode: couponCodeId);
//                       }
//                     });
//                   }
//                 : null,
//             child: Container(
//               color: AppColors.cultured,
//               padding: const EdgeInsets.all(10.0),
//               child: Container(
//                 color: Colors.white,
//                 padding: const EdgeInsets.all(12.0),
//                 child: Row(
//                   children: [
//                     Assets.icons.discountIcon.svg(),
//                     const SizedBox(width: 10.0),
//                     Text(cart.couponCode ?? S.of(context).applyCoupon,
//                         style: const TextStyle(
//                             fontSize: 13.0,
//                             color: Colors.black,
//                             fontWeight: FontWeight.w500)),
//                     if (cart.couponCode != null) ...[
//                       const Spacer(),
//                       InkWell(
//                           onTap: () {
//                             ref
//                                 .read(updateCartProvider.notifier)
//                                 .updateCart(couponCode: '');
//                           },
//                           child: const CircleAvatar(
//                               radius: 12,
//                               backgroundColor: AppColors.red,
//                               child: Icon(Icons.close,
//                                   color: Colors.white, size: 14)))
//                     ]
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ],
//     );
//   }

//   DeliveryType? _getDeliveryType(CartContent cartContent) {
//     return cartContent.normalDelivery ??
//         cartContent.expressDelivery ??
//         cartContent.pickupDelivery;
//   }

//   void _showPaymentMethodSelector(BuildContext context, WidgetRef ref) {
//     showAdaptiveModalBottomSheet<(bool, String, String?)?>(
//         context: context,
//         builder: (context) => PaymentMethodSelector(
//             hasMoreDeliveryMethods:
//                 (cart.cartContent as CartContent).expressDelivery != null ||
//                     (cart.cartContent as CartContent).pickupDelivery != null,
//             isMubadara: cart.mubadara == 1,
//             selectedPaymentMethodId: cart.paymentMethod?.paymentMethodId,
//             selectedPaymentTokenId: cart.savedCard?.paymentTokenId)).then(
//         ((bool, String, String?)? paymentData) {
//       if (paymentData != null) {
//         ref.read(updateCartProvider.notifier).updateCart(
//             useWalletBalance: paymentData.$1 ? 1 : 0,
//             paymentMethodId: paymentData.$2,
//             paymentTokenId: paymentData.$3,
//             paymentToken: paymentData.$3 != null ? 1 : null);
//       }
//     });
//   }
// }

// class _PaymentMethodCard extends StatelessWidget {
//   const _PaymentMethodCard({
//     required this.cart,
//   });

//   final Cart cart;

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: AppColors.lightBlue,
//         border: Border.all(color: AppColors.primary, width: 0.5),
//         borderRadius: BorderRadius.circular(2),
//       ),
//       padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 12.0),
//       child: Row(
//         children: [
//           cart.paymentMethod != null
//               ? AppCachedNetworkImage(
//                   imageUrl: cart.savedCard?.icon ?? cart.paymentMethod!.icon,
//                   height: 20.0)
//               : Assets.icons.cardIcon.svg(),
//           const SizedBox(width: 10.0),
//           Text(
//               cart.savedCard != null
//                   ? '${S.of(context).cardEndingIn} ${cart.savedCard!.cardNumber.substring(cart.savedCard!.cardNumber.length - 4)}'
//                   : cart.paymentMethod?.title ??
//                       S.of(context).addAPaymentMethod,
//               style: const TextStyle(
//                   fontSize: 13,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.black))
//         ],
//       ),
//     );
//   }
// }
 