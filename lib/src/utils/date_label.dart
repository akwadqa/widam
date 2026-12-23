final _englishMonths = RegExp(
  r'\b(January|February|March|April|June|July|August|September|October|'
  r'November|December)\b',
);

/// Shortens the English month of a date the API formatted, e.g.
/// `Tomorrow, 24 December` → `Tomorrow, 24 Dec`. Arabic dates stay as is.
String shortMonthLabel(String dateFormatted) => dateFormatted.replaceAllMapped(
    _englishMonths, (match) => dateFormatted.substring(match.start, match.start + 3));
