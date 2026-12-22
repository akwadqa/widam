import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'fade_circle_loading_indicator.dart';

/// The full-screen loading dialog for one-off actions (submit, update, pay).
///
/// It blocks taps and the back button for the whole request. Drive it from
/// `ref.listen` on the action's [AsyncValue] with [handleAction].
abstract final class AppLoadingDialog {
  static const String _routeName = 'app_loading_dialog';

  static void show(BuildContext context) {
    FocusManager.instance.primaryFocus?.unfocus();
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      useRootNavigator: true,
      routeSettings: const RouteSettings(name: _routeName),
      builder: (_) => const PopScope(
        canPop: false,
        child: Center(child: FadeCircleLoadingIndicator()),
      ),
    );
  }

  /// Removes the loading dialog if it is the top route; never another route.
  static void close(BuildContext context) {
    final navigator = Navigator.of(context, rootNavigator: true);
    navigator.popUntil((route) => route.settings.name != _routeName);
  }

  /// Shows the dialog when [next] starts loading. When it settles, closes the
  /// dialog first, then calls [onError] or [onSuccess].
  static void handleAction<T>(
    BuildContext context,
    AsyncValue<T>? previous,
    AsyncValue<T> next, {
    void Function(Object error, StackTrace stackTrace)? onError,
    VoidCallback? onSuccess,
  }) {
    final wasLoading = previous?.isLoading ?? false;
    if (next.isLoading && !wasLoading) {
      show(context);
      return;
    }
    if (!wasLoading || next.isLoading) return;
    close(context);
    final error = next.error;
    if (next.hasError && error != null) {
      onError?.call(error, next.stackTrace ?? StackTrace.current);
    } else {
      onSuccess?.call();
    }
  }
}
