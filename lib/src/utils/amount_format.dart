import 'package:intl/intl.dart';

import '../../generated/l10n.dart';

const String _qatariRiyalCode = 'QAR';

final NumberFormat _amountFormat = NumberFormat('#,##0.00', 'en');

/// For example "1,050.00".
String formatAmount(num amount) => _amountFormat.format(amount);

String localizedCurrency(String currency, S s) =>
    currency == _qatariRiyalCode ? s.qar : currency;

/// For example "1,050.00 QAR", with the currency in the app language.
String formatPrice(num amount, String currency, S s) =>
    '${formatAmount(amount)} ${localizedCurrency(currency, s)}';
