import 'package:flutter/material.dart';

import '../../../../theme/app_colors.dart';

class ItemUnit extends StatelessWidget {
  const ItemUnit({super.key, required this.stockUom});
  final String? stockUom;
  @override
  Widget build(BuildContext context) {
    return Text(stockUom ?? '',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontSize: 12, color: AppColors.taupeGray));
  }
}
