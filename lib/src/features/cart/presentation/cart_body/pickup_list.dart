import 'package:flutter/material.dart';
import 'package:widam/src/features/cart/presentation/cart_body/pickup_image.dart';
import 'cart_item/cart_item.dart';
import 'pickup_data.dart';
import 'widgets/cart_slot_line.dart';
import '../../../../utils/date_label.dart';
import '../../../../theme/app_colors.dart';

import '../../../../../generated/l10n.dart';
import '../../../../theme/app_text_styles.dart';
import '../../../../utils/amount_format.dart';
import '../../../mubadara_pickup/presentation/mubadara_checkout/widgets/mubadara_checkout_section.dart';
import '../../domain/cart/cart.dart';
import '../../domain/cart/pickup/pickup.dart';
import '../items_container/items_container.dart';

class PickupList extends StatelessWidget {
  const PickupList({super.key, required this.cart});
  final Cart cart;
  @override
  Widget build(BuildContext context) {
    final pickups = cart.cartContent as List<Pickup>;
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          final pickup = pickups[index];
          final deliveryDate = pickup.deliveryDate;
          final timeSlot = pickup.timeSlot;
          final pickupPointName = pickup.pickupPointName;
          final coordinates = pickup.coordinates;
          final slotLabel = S.of(context).pickupTimeSlot.replaceAll('\n', ' ');
          return Padding(
            padding: EdgeInsets.only(top: index != 0 ? 24 : 0),
            child: ItemsContainer(
              title: pickup.timeSlotGroup ??
                  pickupPointName ??
                  S.of(context).pickup,
              timeSlotWidget: deliveryDate != null && timeSlot != null
                  ? CartSlotLine(
                      text:
                          '$slotLabel: ${shortMonthLabel(deliveryDate.dateFormatted)}، ${timeSlot.timeFormatted}')
                  : null,
              content: Column(
                children: [
                  if (pickupPointName != null) ...[
                    MubadaraCheckoutCard(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: PickupData(
                                title: pickupPointName,
                                description:
                                    pickup.address ?? pickup.description ?? '',
                                openingHours: timeSlot?.timeFormatted ?? ''),
                          ),
                          if (coordinates != null) ...[
                            const SizedBox(width: 12),
                            Column(
                              children: [
                                Text(S.of(context).pickupLocation,
                                    style: AppTextStyles.bold12
                                        .copyWith(color: AppColors.navyBlue)),
                                const SizedBox(height: 4),
                                PickupMapImage(
                                  latitude: coordinates.latitude,
                                  longitude: coordinates.longitude,
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                  CartItemsList(items: pickup.websiteItems),
                ],
              ),
              subTotal:
                  formatPrice(pickup.subTotal, cart.currency, S.of(context)),
              itemsCount: pickup.websiteItems.length,
            ),
          );
        },
        childCount: pickups.length,
      ),
    );
  }
}
