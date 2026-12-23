import '../../../network/exception/dio_exceptions.dart';

/// The API asks to accept a new price before it places a feast order.
class FeastPriceChange {
  const FeastPriceChange({required this.grandTotal});

  final num grandTotal;

  /// `null` when [error] is about something else.
  static FeastPriceChange? fromError(Object error) {
    if (error is! ApiException) return null;
    final data = error.errorData;
    final grandTotal = data?['grand_total'];
    if (data?['price_changed'] != 1 || grandTotal is! num) return null;
    return FeastPriceChange(grandTotal: grandTotal);
  }
}

/// Why the feast lines can't be ordered any more, or `null` when [error] is
/// about something else.
String? invalidFeastLinesMessage(Object error) {
  if (error is! ApiException) return null;
  final lines = error.errorData?['invalid_feast_lines'];
  if (lines is! List || lines.isEmpty) return null;
  final messages = {
    for (final line in lines)
      if (line is Map)
        if (line['message'] case final String message) message,
  };
  return messages.isEmpty ? error.toString() : messages.join('\n');
}
