import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../../cart/domain/cart/fulfilment/fulfilment.dart';
import '../mubadara_checkout_controller.dart';
import 'mubadara_checkout_section.dart';

/// Delivery or pickup. A mode the Mubadara doesn't offer is not shown.
class MubadaraCheckoutMethodSelector extends ConsumerWidget {
  const MubadaraCheckoutMethodSelector({super.key, required this.fulfilment});

  final Fulfilment fulfilment;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = fulfilment.fulfilmentMode;
    final controller = ref.read(mubadaraCheckoutControllerProvider.notifier);
    return MubadaraCheckoutSection(
      title: S.of(context).fulfilmentMethod,
      isRequired: true,
      child: Row(
        children: [
          if (fulfilment.isDeliveryAvailable)
            Expanded(
              child: _MethodCard(
                icon: Icons.local_shipping_outlined,
                title: S.of(context).fulfilmentDelivery,
                subtitle: S.of(context).fulfilmentDeliverySubtitle,
                isSelected: mode == FulfilmentMode.delivery,
                onTap: () => controller.selectMode(FulfilmentMode.delivery),
              ),
            ),
          if (fulfilment.isDeliveryAvailable && fulfilment.isPickupAvailable)
            const SizedBox(width: 10),
          if (fulfilment.isPickupAvailable)
            Expanded(
              child: _MethodCard(
                icon: Icons.storefront_outlined,
                title: S.of(context).fulfilmentPickup,
                subtitle: S.of(context).fulfilmentPickupSubtitle,
                isSelected: mode == FulfilmentMode.pickup,
                onTap: () => controller.selectMode(FulfilmentMode.pickup),
              ),
            ),
        ],
      ),
    );
  }
}

class _MethodCard extends StatelessWidget {
  const _MethodCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool isSelected;
  final VoidCallback onTap;

  static const double _height = 104;
  static const double _iconBoxSize = 38;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? AppColors.snowBlue : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: isSelected ? AppColors.navyBlue : AppColors.borderGray,
          width: isSelected ? 2 : 1,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: isSelected ? null : onTap,
        child: SizedBox(
          height: _height,
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: _iconBoxSize,
                      height: _iconBoxSize,
                      decoration: BoxDecoration(
                        color: AppColors.iceBlue,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(icon, size: 22, color: AppColors.navyBlue),
                    ),
                    const SizedBox(height: 4),
                    Text(title,
                        style: AppTextStyles.bold15
                            .copyWith(color: AppColors.navyBlue)),
                    Text(subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.medium12
                            .copyWith(color: AppColors.slateGray)),
                  ],
                ),
              ),
              if (isSelected)
                const PositionedDirectional(
                  top: 10,
                  end: 10,
                  child: _SelectedBadge(),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SelectedBadge extends StatelessWidget {
  const _SelectedBadge();

  static const double _size = 22;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: _size,
      height: _size,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.navyBlue,
      ),
      child: const Icon(Icons.check_rounded, size: 14, color: Colors.white),
    );
  }
}
