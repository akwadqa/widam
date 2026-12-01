/// Sizes of the "Shop by category" block grid.
abstract final class CategoriesBlockDimensions {
  static const double horizontalPadding = 16;
  static const double columnsSpacing = 12;
  static const double rowsSpacing = 10;
  static const double cardRadius = 18;
  static const double cardPadding = 6;
  static const double imageRadius = 14;
  static const double titleTopSpacing = 4;
  static const double titleBottomSpacing = 8;
  static const int titleMaxLines = 2;

  /// The backend does not limit the rows, so the grid always uses this many
  /// and scrolls horizontally when the items need more columns.
  static const int rowsCount = 3;

  /// Columns that fill the width when every column is visible.
  static const int visibleColumns = 3;

  /// Columns that fit the width when there are more, so the next column
  /// peeks in and hints that the grid scrolls.
  static const double visibleColumnsWithPeek = 3.4;

  /// Image height relative to its width.
  static const double imageAspectRatio = 0.92;

  /// Few items stay in one row instead of one item per row; the grid only
  /// grows to [rowsCount] rows when the first rows are full.
  static int rowsFor(int itemsCount) {
    final rows = (itemsCount / visibleColumns).ceil();
    return rows < rowsCount ? rows : rowsCount;
  }

  static int columnsCount(int itemsCount) {
    final rows = rowsFor(itemsCount);
    return rows == 0 ? 0 : (itemsCount / rows).ceil();
  }

  /// Width of one card for the given block width.
  static double cardWidth(double availableWidth, {required int columns}) {
    if (columns > visibleColumns) {
      final width = availableWidth -
          horizontalPadding -
          columnsSpacing * visibleColumnsWithPeek.floor();
      return width / visibleColumnsWithPeek;
    }
    final width = availableWidth -
        horizontalPadding * 2 -
        columnsSpacing * (visibleColumns - 1);
    return width / visibleColumns;
  }

  /// Scroll pages shown by the dots under the grid.
  static int pagesCount(int columns) => (columns / visibleColumns).ceil();
}
