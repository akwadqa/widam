import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../utils/utils.dart';
import '../../../item_groups/presentation/item_group_screen/params_controller.dart';
import '../../domain/basic_item_group/basic_item_group.dart';

/// Opens the screen of [itemGroup] with its filter parameters.
void openItemGroup({
  required BuildContext context,
  required WidgetRef ref,
  required BasicItemGroup itemGroup,
}) {
  ref.read(paramsControllerProvider.notifier).set(itemGroup.parameters);
  pushItemGroupScreen(context: context, itemGroupId: itemGroup.itemGroupId);
}
