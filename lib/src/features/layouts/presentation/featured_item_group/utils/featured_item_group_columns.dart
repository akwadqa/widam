/// Splits [items] into the columns of a "Featured Item Group" block:
/// - one or two items: a single row, one item per column;
/// - three or more: two rows, two items per column.
///
/// Every page of four reads row by row (1 2 / 3 4), so the columns of a page
/// are (1, 3) and (2, 4).
List<List<T>> featuredItemGroupColumns<T>(List<T> items) {
  const rows = 2;
  const pageSize = rows * 2;
  if (items.length <= 2) {
    return [
      for (final item in items) [item],
    ];
  }
  final columns = <List<T>>[];
  for (var start = 0; start < items.length; start += pageSize) {
    final page = items.skip(start).take(pageSize).toList();
    final columnsCount = (page.length / rows).ceil();
    for (var column = 0; column < columnsCount; column++) {
      columns.add([
        for (var i = column; i < page.length; i += columnsCount) page[i],
      ]);
    }
  }
  return columns;
}
