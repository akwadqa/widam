import 'package:flutter/material.dart';

import '../../../../theme/app_colors.dart';
import '../../../../utils/utils.dart';

/// Opens [child] in the rounded bottom sheet of the feast pages.
Future<T?> showFeastSheet<T>(
        {required BuildContext context, required Widget child}) =>
    showAdaptiveModalBottomSheet<T>(
      context: context,
      backgroundColor: Colors.white,
      clipBehavior: Clip.antiAlias,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(26))),
      builder: (_) => _FeastSheet(child: child),
    );

class _FeastSheet extends StatelessWidget {
  const _FeastSheet({required this.child});

  final Widget child;

  static const double _maxHeightFactor = 0.85;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: ConstrainedBox(
        constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * _maxHeightFactor),
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 5,
                  decoration: BoxDecoration(
                    color: AppColors.periwinkleGray,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                const SizedBox(height: 12),
                child,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
