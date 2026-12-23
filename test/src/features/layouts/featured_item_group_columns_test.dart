import 'package:flutter_test/flutter_test.dart';
import 'package:widam/src/features/layouts/presentation/featured_item_group/utils/featured_item_group_columns.dart';

void main() {
  List<List<int>> columns(int count) =>
      featuredItemGroupColumns([for (var i = 1; i <= count; i++) i]);

  test('one or two items stay on a single row', () {
    expect(columns(0), isEmpty);
    expect(columns(1), [[1]]);
    expect(columns(2), [[1], [2]]);
  });

  test('three or four items fill two rows without scrolling', () {
    expect(columns(3), [[1, 3], [2]]);
    expect(columns(4), [[1, 3], [2, 4]]);
  });

  test('more than four items keep two rows and add columns', () {
    expect(columns(5), [[1, 3], [2, 4], [5]]);
    expect(columns(6), [[1, 3], [2, 4], [5, 6]]);
    expect(columns(8), [[1, 3], [2, 4], [5, 7], [6, 8]]);
  });
}
