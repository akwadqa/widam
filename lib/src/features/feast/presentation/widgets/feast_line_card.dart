import 'package:flutter/material.dart';

import '../../../../../generated/l10n.dart';
import '../../../../theme/app_colors.dart';
import '../../../../theme/app_text_styles.dart';
import '../../../../utils/amount_format.dart';
import '../../domain/feast_line.dart';
import 'feast_line_details.dart';
import 'feast_line_image.dart';

/// One feast of the cart or of an order: the lamb, its price and what was
/// chosen for it.
class FeastLineCard extends StatelessWidget {
  const FeastLineCard({
    super.key,
    required this.name,
    required this.imageUrl,
    required this.quantity,
    required this.total,
    required this.currency,
    required this.feast,
    this.trailing,
    this.footer,
  });

  final String name;
  final String? imageUrl;
  final int quantity;
  final double total;
  final String currency;
  final FeastLine feast;

  /// Next to the name, e.g. the delete button.
  final Widget? trailing;

  /// Under the chosen options.
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final trailing = this.trailing;
    final footer = this.footer;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.solitudeBlue),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          FeastLineImage(imageUrl: imageUrl, quantity: quantity),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 4,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 8,
                  children: [
                    Expanded(
                      child: Text(s.feastItemName(name.trim()),
                          style: AppTextStyles.bold14
                              .copyWith(color: AppColors.navyBlue)),
                    ),
                    if (trailing != null) trailing,
                  ],
                ),
                Text(formatPrice(total, currency, s),
                    style: AppTextStyles.heavy15
                        .copyWith(color: AppColors.navyBlue)),
                FeastLineDetails(feast: feast),
                if (footer != null) footer,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
