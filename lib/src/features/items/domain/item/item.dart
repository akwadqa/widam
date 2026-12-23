import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:widam/src/features/layouts/domain/basic_item_group/basic_item_group.dart';

import '../../../addresses/domain/address/warehouse.dart';
import '../../../tags/domain/tag/tag.dart';
import 'price.dart';

part 'item.freezed.dart';
part 'item.g.dart';

@freezed
abstract class Item with _$Item {
  factory Item({
    required String websiteItemId,
    required String websiteItemName,
    required String? websiteItemShortName,
    required String? websiteItemType,
    required num? maxQty,
    required num? minQty,
    required String? stockUom,
    required String? websiteItemImage,
    required String? itemGroup,
    required int? isExpressItem,
    required Price price,
    @Default([]) List<Tag> tags,
    required int inStock,
    required int? isMubadara,
    required String? mubadaraId,
    required Warehouse? warehouse,
    int? isFeastItem,
  }) = _Item;

  factory Item.fromJson(Map<String, dynamic> json) => _$ItemFromJson(json);
}
extension ItemAsGroupExtension on Item {
  BasicItemGroup toBasicItemGroup() {
    return BasicItemGroup(
      itemGroupId: websiteItemId,
      itemGroupImage: websiteItemImage??"",
      itemGroupName: websiteItemName,
      parameters: ""
    );
  }
}
