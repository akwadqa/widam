import 'package:flutter/material.dart';

import '../../../../../common_widgets/app_cached_network_image.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../../../utils/utils.dart';
import '../../../../addresses/domain/address/address.dart';
import 'mubadara_checkout_section.dart';

/// The delivery address with a small map of its location.
class MubadaraCheckoutAddressCard extends StatelessWidget {
  const MubadaraCheckoutAddressCard({super.key, required this.address});

  final Address address;

  static const double _mapWidth = 96;
  static const double _mapHeight = 72;

  @override
  Widget build(BuildContext context) {
    final latitude = address.latitude;
    final longitude = address.longitude;
    final line = [
      address.buildingNo,
      address.streetNo,
      address.country.countryName,
    ].nonNulls.where((part) => part.isNotEmpty).join('، ');
    return MubadaraCheckoutCard(
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: latitude != null && longitude != null
                ? AppCachedNetworkImage(
                    width: _mapWidth,
                    height: _mapHeight,
                    imageUrl: getMapImageURL(
                        latitude,
                        longitude,
                        Directionality.of(context) == TextDirection.ltr
                            ? 'en'
                            : 'ar'),
                  )
                : const SizedBox(
                    width: _mapWidth,
                    height: _mapHeight,
                    child: ColoredBox(
                      color: AppColors.iceBlue,
                      child: Icon(Icons.location_on_outlined,
                          color: AppColors.navyBlue),
                    ),
                  ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                        child: _AddressTypeTag(text: address.addressTitle)),
                    const SizedBox(width: 6),
                    Flexible(
                      flex: 2,
                      child: Text(address.fullName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.bold14
                              .copyWith(color: AppColors.navyBlue)),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Text(line,
                    style: AppTextStyles.medium13
                        .copyWith(color: AppColors.slateGray)),
                const SizedBox(height: 3),
                Text(address.phone,
                    textDirection: TextDirection.ltr,
                    style: AppTextStyles.bold13
                        .copyWith(color: AppColors.navyBlue)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AddressTypeTag extends StatelessWidget {
  const _AddressTypeTag({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.iceBlue,
        borderRadius: BorderRadius.circular(11),
      ),
      child: Text(text,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.bold11.copyWith(color: AppColors.navyBlue)),
    );
  }
}
