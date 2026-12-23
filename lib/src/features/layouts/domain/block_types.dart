/// `block_type` values the app knows how to show.
abstract final class BlockTypes {
  static const String mubadara = 'Mubadara';
  static const String itemGroup = 'Item Group';
  static const String featuredItemGroup = 'Featured Item Group';
  static const String item = 'Item';
  static const String banner = 'Banner';
  static const String tile = 'Tile';
  static const String layout = 'Layout';

  /// Types shown on the page. Others are skipped, so a block type the
  /// backend adds later does not break older app versions.
  static const Set<String> supported = {
    mubadara,
    itemGroup,
    featuredItemGroup,
    item,
    banner,
    tile,
  };
}

/// Shape of the banners of a Banner block (`banner_view`). Both scroll
/// horizontally.
enum BannerViewType {
  /// Wide banners in an auto playing carousel.
  horizontal('Horizontal'),

  /// Tall banners in an auto playing carousel, the next one peeking in.
  vertical('Vertical');

  const BannerViewType(this.apiValue);

  final String apiValue;

  /// Unknown or missing values fall back to [horizontal], the API default.
  static BannerViewType fromApi(String? value) => values.firstWhere(
        (type) => type.apiValue == value,
        orElse: () => horizontal,
      );
}
