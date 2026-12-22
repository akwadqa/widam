import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:image_picker/image_picker.dart';

part 'mubadara_item_state.freezed.dart';

/// What the customer entered on the Mubadara item page.
@freezed
abstract class MubadaraItemState with _$MubadaraItemState {
  const MubadaraItemState._();

  const factory MubadaraItemState({
    @Default('') String qid,
    XFile? qidFront,
    XFile? qidBack,
    @Default(AsyncData(null)) AsyncValue<void> addToCart,
  }) = _MubadaraItemState;

  static const int qidLength = 11;

  bool get isQidComplete => qid.length == qidLength;

  bool get hasQidError => qid.isNotEmpty && !isQidComplete;

  bool get hasQidPhotos => qidFront != null && qidBack != null;
}
