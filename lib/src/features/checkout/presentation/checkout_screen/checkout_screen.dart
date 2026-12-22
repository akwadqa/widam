import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../generated/l10n.dart';

import '../../../cart/presentation/cart_body/cart_controller.dart';
import '../../../mubadara_pickup/presentation/mubadara_checkout/mubadara_checkout_body.dart';
import '../checkout_body/checkout_body.dart';

@RoutePage()
class CheckoutScreen extends ConsumerWidget {
  const CheckoutScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // A Mubadara cart that offers pickup has a `fulfilment` block; it gets
    // its own checkout with the delivery / pickup choice.
    final hasFulfilment = ref.watch(cartControllerProvider
        .select((cart) => cart.value?.fulfilment != null));
    if (hasFulfilment) {
      return const Scaffold(
        backgroundColor: Colors.white,
        body: MubadaraCheckoutBody(),
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(S.of(context).checkout),
      ),
      body: const CheckoutBody(),
    );
  }
}
