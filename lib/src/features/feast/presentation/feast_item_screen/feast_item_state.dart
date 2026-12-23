import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'feast_item_state.freezed.dart';

/// What the customer chose on the feast item page.
@freezed
abstract class FeastItemState with _$FeastItemState {
  const factory FeastItemState({
    String? kitchenId,

    /// The chosen value by option id.
    @Default({}) Map<String, String> selected,
    @Default(1) int quantity,
    @Default(AsyncData(null)) AsyncValue<void> save,
  }) = _FeastItemState;
}
