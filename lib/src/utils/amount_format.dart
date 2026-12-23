import 'package:intl/intl.dart';

import '../../generated/l10n.dart';

const String _qatariRiyalCode = 'QAR';

final NumberFormat _amountFormat = NumberFormat('#,##0.00', 'en');

final NumberFormat _shortAmountFormat = NumberFormat('#,##0.##', 'en');

/// For example "1,050.00".
String formatAmount(num amount) => _amountFormat.format(amount);

/// Without trailing zeros, for example "1,050".
String formatShortAmount(num amount) => _shortAmountFormat.format(amount);

String localizedCurrency(String currency, S s) =>
    currency == _qatariRiyalCode ? s.qar : currency;

/// For example "1,050.00 QAR", with the currency in the app language.
String formatPrice(num amount, String currency, S s) =>
    '${formatAmount(amount)} ${localizedCurrency(currency, s)}';

/// For example "1,050 QAR".
String formatShortPrice(num amount, String currency, S s) =>
    '${formatShortAmount(amount)} ${localizedCurrency(currency, s)}';
