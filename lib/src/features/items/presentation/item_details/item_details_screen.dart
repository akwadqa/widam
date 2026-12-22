import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:status_bar_control/status_bar_control.dart';
import 'package:widam/src/features/items/presentation/item_details/item_details_body/item_details_body.dart';

import '../mubadara_item/mubadara_item_body.dart';
import 'item_details_controller.dart';

@RoutePage()
class ItemDetailsScreen extends ConsumerStatefulWidget {
  const ItemDetailsScreen(
      {super.key,
      required this.itemId,
      this.mubadaraId,
      this.attributionToken});

  final String itemId;
  final String? mubadaraId;
  final String? attributionToken;

  @override
  ConsumerState<ItemDetailsScreen> createState() => _ItemDetailsScreenState();
}

class _ItemDetailsScreenState extends ConsumerState<ItemDetailsScreen> {
  /// Mubadara items have their own page design, with the status bar visible.
  bool get _isMubadara => widget.mubadaraId != null;

  @override
  void initState() {
    Future(() {
      ref
          .read(itemDetailsControllerProvider.notifier)
          .getItemDetails(itemId: widget.itemId, mubadaraId: widget.mubadaraId);
    });
    if (!_isMubadara) _setHiddenStatusBar(true);
    super.initState();
  }

  Future<void> _setHiddenStatusBar(bool isHidden) async {
    await StatusBarControl.setHidden(isHidden);
  }

  @override
  Widget build(BuildContext context) {
    if (_isMubadara) {
      return Scaffold(
        backgroundColor: Colors.white,
        body: MubadaraItemBody(attributionToken: widget.attributionToken),
      );
    }
    return MediaQuery.removePadding(
      context: context,
      removeTop: true,
      child: Scaffold(
        body: ItemDetailsBody(attributionToken: widget.attributionToken),
      ),
    );
  }

  @override
  void dispose() {
    if (!_isMubadara) _setHiddenStatusBar(false);
    super.dispose();
  }
}
