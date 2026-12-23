import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../feast/domain/feast_line.dart';

part 'item.freezed.dart';
part 'item.g.dart';

@freezed
abstract class Item with _$Item {
  factory Item({
    required String? websiteItemId,
    required String? websiteItemName,
    required String? imageView,
    required double quantity,
    double? rate,
    String? row,
    FeastLine? feast,
    double? feastCharge,
  }) = _Item;

  factory Item.fromJson(Map<String, dynamic> json) => _$ItemFromJson(json);
}
