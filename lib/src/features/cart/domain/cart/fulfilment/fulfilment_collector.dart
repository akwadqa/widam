import 'package:freezed_annotation/freezed_annotation.dart';

part 'fulfilment_collector.freezed.dart';
part 'fulfilment_collector.g.dart';

/// Who collects a pickup order. The API masks the [qid] (`*******0041`).
@freezed
abstract class FulfilmentCollector with _$FulfilmentCollector {
  const FulfilmentCollector._();

  const factory FulfilmentCollector({
    required String? type,
    required String? name,
    required String? qid,
  }) = _FulfilmentCollector;

  factory FulfilmentCollector.fromJson(Map<String, dynamic> json) =>
      _$FulfilmentCollectorFromJson(json);

  CollectorType? get collectorType => CollectorType.fromApi(type);
}

enum CollectorType {
  myself('Myself'),
  someoneElse('Someone else');

  const CollectorType(this.apiValue);
  final String apiValue;

  static CollectorType? fromApi(String? value) {
    for (final type in values) {
      if (type.apiValue == value) return type;
    }
    return null;
  }
}
