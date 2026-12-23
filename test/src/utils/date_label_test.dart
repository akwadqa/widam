import 'package:flutter_test/flutter_test.dart';
import 'package:widam/src/utils/date_label.dart';

void main() {
  test('shortens English months only', () {
    expect(shortMonthLabel('Tomorrow, 24 December'), 'Tomorrow, 24 Dec');
    expect(shortMonthLabel('Friday, 05 May'), 'Friday, 05 May');
    expect(shortMonthLabel('24 Dec'), '24 Dec');
    expect(shortMonthLabel('غدًا, 24 ديسمبر'), 'غدًا, 24 ديسمبر');
  });
}
