import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../common_widgets/app_loading_dialog.dart';
import '../../../../common_widgets/banner/app_banner.dart';
import '../../../../common_widgets/banner/app_banner_dialog.dart';
import '../../../cart/presentation/cart_item_added_dialog/go_to_cart_controller.dart';
import '../../../items/domain/item_details/item_details.dart';
import '../../domain/feast_kitchen_x.dart';
import '../../domain/feast_options.dart';
import '../feast_item_details_provider.dart';
import '../feast_kitchen_sheet/feast_kitchen_sheet.dart';
import 'feast_item_controller.dart';
import 'widgets/feast_item_bottom_bar.dart';
import 'widgets/feast_item_header.dart';
import 'widgets/feast_item_info.dart';
import 'widgets/feast_item_option_section.dart';
import 'widgets/feast_item_skeleton.dart';

class FeastItemBody extends ConsumerWidget {
  const FeastItemBody({super.key, required this.args});

  final FeastItemArgs args;

  void _onSaved(BuildContext context, WidgetRef ref) {
    // An edited line was opened from the cart, so going back is enough.
    if (args.cartLine != null) {
      context.maybePop();
      return;
    }
    ref.read(goToTabControllerProvider.notifier).goToCart();
    context.router.popUntilRoot();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(
      feastItemControllerProvider(args).select((state) => state.save),
      (previous, next) => AppLoadingDialog.handleAction(
        context,
        previous,
        next,
        onError: (error, stackTrace) =>
            showAppBannerDialog(context, error.toString(), stackTrace),
        onSuccess: () => _onSaved(context, ref),
      ),
    );
    return ref.watch(feastItemDetailsProvider(args.itemId)).when(
          data: (item) => _FeastItemContent(args: args, item: item),
          error: (error, stackTrace) => SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child:
                  AppBanner(message: error.toString(), stackTrace: stackTrace),
            ),
          ),
          loading: () => const FeastItemSkeleton(),
        );
  }
}

class _FeastItemContent extends ConsumerStatefulWidget {
  const _FeastItemContent({required this.args, required this.item});

  final FeastItemArgs args;
  final ItemDetails item;

  @override
  ConsumerState<_FeastItemContent> createState() => _FeastItemContentState();
}

class _FeastItemContentState extends ConsumerState<_FeastItemContent> {
  static const double _sectionGap = 18;

  FeastItemControllerProvider get _provider =>
      feastItemControllerProvider(widget.args);

  FeastKitchen? _kitchen(String? kitchenId) =>
      widget.item.feastOptions?.kitchens
          .where((kitchen) => kitchen.kitchenId == kitchenId)
          .firstOrNull;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (_kitchen(ref.read(_provider).kitchenId) == null) _changeKitchen();
    });
  }

  Future<void> _changeKitchen() async {
    final kitchenId =
        await showFeastKitchenSheet(context, itemId: widget.args.itemId);
    if (kitchenId == null || !mounted) return;
    ref.read(_provider.notifier).selectKitchen(kitchenId);
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final kitchen =
        _kitchen(ref.watch(_provider.select((state) => state.kitchenId)));
    final selected = ref.watch(_provider.select((state) => state.selected));
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                FeastItemHeader(item: item),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: _sectionGap,
                    children: [
                      FeastItemInfo(
                        item: item,
                        kitchen: kitchen,
                        onChangeKitchen: _changeKitchen,
                      ),
                      if (kitchen != null)
                        for (final (index, option) in kitchen.options.indexed)
                          FeastItemOptionSection(
                            number: index + 1,
                            option: option,
                            selectedValue: selected[option.optionId],
                            currency: item.price.currency,
                            isLocked:
                                kitchen.isLockedToOneTray(option, selected),
                            onSelected: (value) => ref
                                .read(_provider.notifier)
                                .selectValue(kitchen, option.optionId, value),
                          ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        FeastItemBottomBar(
          args: widget.args,
          item: item,
          kitchen: kitchen,
          onChooseKitchen: _changeKitchen,
        ),
      ],
    );
  }
}
