import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../routing/app_router.gr.dart';
import '../../app_data/application/app_data_controller.dart';

/// Back handling of the sign-in pages. An expired session opens them with no
/// page behind, so going back starts the app again as a guest.
class AuthPopScope extends ConsumerWidget {
  const AuthPopScope({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PopScope(
      canPop: context.router.canPop(),
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _restartApp(context.router, ref);
      },
      child: child,
    );
  }
}

/// Leaves the sign-in pages after a successful sign-in or registration.
void finishAuth(BuildContext context, WidgetRef ref) {
  final router = context.router;
  if (router.canPop()) {
    router.popUntilRoot();
  } else {
    _restartApp(router, ref);
  }
}

void _restartApp(StackRouter router, WidgetRef ref) {
  // Drops the failed answer of the expired session.
  ref.invalidate(appDataControllerProvider);
  router.replaceAll([const AppInitialScreen()]);
}
