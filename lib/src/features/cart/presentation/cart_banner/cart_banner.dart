import 'package:flutter/material.dart';
import 'package:widam/src/common_widgets/forward_submit_button.dart';

import '../../../../../gen/assets.gen.dart';
import '../../../../theme/app_colors.dart';

class CartBanner extends StatelessWidget {
  const CartBanner(
      {super.key,
      required this.title,
      this.subtitle,
      required this.buttonText,
      required this.onPressed});
  final String title;
  final String? subtitle;
  final String buttonText;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.snowBlue,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.solitudeBlue),
        ),
        padding: const EdgeInsets.all(16),
        margin: const EdgeInsets.symmetric(horizontal: 16),
        width: double.infinity,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Assets.images.cartBannerImage.svg(),
          const SizedBox(height: 20),
          Text(
            title,
            style: const TextStyle(
                fontWeight: FontWeight.w500, color: AppColors.navyBlue),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(
              subtitle!,
              style: const TextStyle(color: AppColors.navyBlue),
            ),
          ],
          const SizedBox(height: 8),
          const RotatedBox(
            quarterTurns: 2,
            child: Icon(
              Icons.trending_flat,
              color: AppColors.navyBlue,
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
              width: MediaQuery.sizeOf(context).width * 0.6,
              child: ForwardSubmitButton(
                  title: buttonText, onPressed: onPressed, hasArrow: false))
        ]),
      ),
    );
  }
}
