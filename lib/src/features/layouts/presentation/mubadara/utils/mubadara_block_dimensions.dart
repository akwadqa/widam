/// Sizes shared by the Mubadara block, its items list and its skeleton.
abstract final class MubadaraBlockDimensions {
  static const double horizontalPadding = 16;
  static const double itemsSpacing = 12;
  static const double cardRadius = 20;
  static const double cardPadding = 8;
  static const double imageRadius = 14;
  static const double buttonHeight = 42;

  /// Image height relative to the card width.
  static const double imageAspectRatio = 0.78;

  /// Cards that fit the width when every item is visible.
  static const double visibleCards = 2;

  /// Cards that fit the width when there are more items, so the next card
  /// peeks in and hints that the list scrolls.
  static const double visibleCardsWithPeek = 2.2;

  /// Width of one card for the given block content width.
  static double cardWidth(double availableWidth, {required int itemsCount}) {
    final contentWidth = availableWidth - horizontalPadding * 2;
    if (itemsCount > visibleCards) {
      return (contentWidth - itemsSpacing * 2) / visibleCardsWithPeek;
    }
    return (contentWidth - itemsSpacing) / visibleCards;
  }
}
