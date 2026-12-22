import 'block_types.dart';

class Block<T> {
  Block(
      {required this.blockId,
      required this.blockType,
      required this.popups,
      required this.title,
      required this.background,
      required this.icon,
      required this.viewType,
      required this.itemGroupBackground,
      required this.data,
      required this.isDynamic,
      required this.fillingToShow,
      required this.showTitle,
      required this.showTitleBlock,
      required this.attributionToken,
      this.hasGradient = false,
      this.bannerView = BannerViewType.horizontal,
      this.backgroundImage});

  final String blockId;
  final String blockType;
  final int? popups;
  final String? title;
  final String background;
  final String? icon;
  final String? viewType;
  final String? itemGroupBackground;
  final T data;
  final int isDynamic;
  final String? fillingToShow;

  /// `show_title` and `show_title_block`: 0 hides the title of the block or
  /// of its items. The title stays visible when the API doesn't send them.
  final int? showTitle;
  final int? showTitleBlock;
  final String? attributionToken;

  /// `has_gradient`: show [background] as a gradient instead of a flat color.
  final bool hasGradient;

  /// `banner_view`, used by Banner blocks.
  final BannerViewType bannerView;

  /// `background_image`, used by Mubadara blocks. Already in the language of
  /// the request (`Accept-Language`).
  final String? backgroundImage;

  factory Block.fromJson(Map<String, dynamic> json, Function(dynamic) create) {
    return Block(
      popups: json['popups'],
      showTitle: json['show_title'],
      showTitleBlock: json['show_title_block'],
      blockId: json['block_id'],
      blockType: json['block_type'],
      title: json['title'],
      background: json['background'],
      icon: json['icon'],
      viewType: json['view_type'],
      itemGroupBackground: json['item_group_background'],
      data: json['data'] != null ? create(json['data']) : null,
      isDynamic: json['is_dynamic'],
      fillingToShow: json['filling_to_show'],
      attributionToken: json['attribution_token'],
      hasGradient: json['has_gradient'] == 1,
      bannerView: BannerViewType.fromApi(json['banner_view']),
      backgroundImage: json['background_image'],
    );
  }
}
