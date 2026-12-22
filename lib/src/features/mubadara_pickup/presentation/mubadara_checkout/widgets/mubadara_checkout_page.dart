import 'package:flutter/material.dart';

import 'mubadara_checkout_header.dart';

/// The checkout layout: a light-blue header, scrolling sections and a bar
/// pinned at the bottom.
class MubadaraCheckoutPage extends StatelessWidget {
  const MubadaraCheckoutPage(
      {super.key, required this.children, this.bottomBar});

  final List<Widget> children;
  final Widget? bottomBar;

  static const double _outlineSize = 200;
  static const double _outlineOffset = -60;

  @override
  Widget build(BuildContext context) {
    final bottomBar = this.bottomBar;
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Stack(
              children: [
                const MubadaraCheckoutHeaderBackground(),
                PositionedDirectional(
                  top: _outlineOffset,
                  end: _outlineOffset,
                  child: Container(
                    width: _outlineSize,
                    height: _outlineSize,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: Colors.white.withValues(alpha: 0.9), width: 3),
                    ),
                  ),
                ),
                SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const MubadaraCheckoutHeader(),
                        const SizedBox(height: 16),
                        ...children,
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (bottomBar != null) bottomBar,
      ],
    );
  }
}
