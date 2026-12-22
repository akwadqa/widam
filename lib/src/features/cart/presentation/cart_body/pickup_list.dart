import 'package:flutter/material.dart';
import 'package:widam/src/features/cart/presentation/cart_body/pickup_image.dart';
import 'cart_item/cart_item.dart';
import 'pickup_data.dart';
import '../../../../theme/app_colors.dart';

import '../../../../../generated/l10n.dart';
import '../../../time_slots/presentation/time_slot_label.dart';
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
          return Padding(
            padding: EdgeInsets.only(top: index != 0 ? 20 : 0),
            child: ItemsContainer(
                title: pickup.timeSlotGroup ??
                    pickupPointName ??
                    S.of(context).pickup,
                timeSlotWidget: deliveryDate != null && timeSlot != null
                    ? TimeSlotLabel(
                        formattedDate: deliveryDate.dateFormatted,
                        formattedTime: timeSlot.timeFormatted,
                        customeTitle: S.of(context).pickupTimeSlot,
                      )
                    : const SizedBox.shrink(),
                content: Column(children: [
                  if (pickupPointName != null)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Flexible(
                          child: PickupData(
                              title: pickupPointName,
                              description:
                                  pickup.address ?? pickup.description ?? '',
                              openingHours: timeSlot?.timeFormatted ?? ''),
                        ),
                        const SizedBox(height: 10),
                        if (coordinates != null)
                          Flexible(
                            child: Column(
                              children: [
                                Text(S.of(context).pickupLocation,
                                    style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.darkBlue)),
                                const SizedBox(height: 2),
                                PickupMapImage(
                                  latitude: coordinates.latitude,
                                  longitude: coordinates.longitude,
                                )
                              ],
                            ),
                          )
                      ],
                    ),
                  const SizedBox(height: 15),
                  ...pickup.websiteItems.map((e) => CartItem(itemDetails: e))
                ]),
                subTotal: '${pickup.subTotal} ${cart.currency}',
                itemsCount: pickup.websiteItems.length.toString()),
          );
        },
        childCount: pickups.length,
      ),
    );
  }
}
