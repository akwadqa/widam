import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart' hide Banner;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:widam/src/routing/app_router.gr.dart';
import '../../../../utils/magnetic_scroll_physics.dart';
import '../../../../utils/utils.dart';

import '../../../../common_widgets/app_cached_network_image.dart';
import '../../domain/banner/banner.dart';
import '../../domain/block_types.dart';
import '../widgets/block_section_header.dart';
import 'carousel_dots_indicator.dart';

class BannerView extends ConsumerWidget {
  const BannerView({
    super.key,
    required this.banners,
    this.viewType = BannerViewType.horizontal,
  });
  final List<Banner> banners;
  final BannerViewType viewType;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final firstBanner = banners.firstOrNull;
    if (firstBanner == null) return const SizedBox.shrink();
    if (viewType == BannerViewType.vertical) {
      return _TallBannersCarousel(
          banners: banners,
          onTap: (banner) => _onBannerTap(context, banner, ref));
    }
    if (banners.length == 1) {
      return _BannerImage(
          banner: firstBanner,
          onTap: () => _onBannerTap(context, firstBanner, ref));
    }
    return _BannerCarousel(
        banners: banners,
        onTap: (index) => _onBannerTap(context, banners[index], ref));
  }

  void _onBannerTap(BuildContext context, Banner banner, WidgetRef ref) {
    if (banner.bannerType == 'Banner') {
      return;
    }
    if (banner.bannerType == 'Item Group' && banner.bannerLink != null) {
      context.pushRoute(ItemGroupScreen(itemGroupId: banner.bannerLink!));
    } else if (banner.bannerType == 'Website Item') {
      navigateToItemDetails(
          context: context,
          ref: ref,
          mubadaraId: banner.mubadaraId,
          isMubadara: banner.mubadaraId != null ? 1 : 0,
          itemId: banner.bannerLink!,
          itemType: 'V');
    } else if (banner.bannerType == 'Mubadara') {
      if (banner.udhiyah == 1) {
        context.pushRoute(const UdhiyaCouponsScreen());
      } else {
        context
            .pushRoute(MubadaraItemsScreen(mubadaraId: banner.bannerLink!))
            .then((index) {
          if (index is int && context.mounted) {
            context.tabsRouter.setActiveIndex(index);
          }
        });
      }
    }
  }
}

class _BannerImage extends StatelessWidget {
  const _BannerImage({required this.banner, required this.onTap});
  final Banner banner;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(4),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: CachedNetworkImage(
          imageUrl: banner.bannerImage,
          fit: BoxFit.fitWidth,
          width: double.infinity,
        ),
      ),
    );
  }
}

/// Tall banners in an endless, auto playing carousel without dots. The banner
/// starts at the page margin and the next one peeks in.
class _TallBannersCarousel extends StatelessWidget {
  const _TallBannersCarousel({required this.banners, required this.onTap});

  final List<Banner> banners;
  final ValueChanged<Banner> onTap;

  static const double _spacing = BlockSectionHeader.horizontalPadding;
  static const double _radius = 26;

  /// Banner width relative to the screen, and height relative to the width.
  static const double _widthFactor = 0.67;
  static const double _heightFactor = 1.42;

  @override
  Widget build(BuildContext context) {
    final hasSeveral = banners.length > 1;
    return LayoutBuilder(builder: (context, constraints) {
      final width = constraints.maxWidth * _widthFactor;
      return CarouselSlider.builder(
        itemCount: banners.length,
        itemBuilder: (context, index, _) => Padding(
          padding: const EdgeInsetsDirectional.only(start: _spacing),
          child: GestureDetector(
            onTap: () => onTap(banners[index]),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(_radius),
              child: AppCachedNetworkImage(
                imageUrl: banners[index].bannerImage,
                width: double.infinity,
                height: double.infinity,
              ),
            ),
          ),
        ),
        options: CarouselOptions(
          height: width * _heightFactor,
          viewportFraction: (width + _spacing) / constraints.maxWidth,
          padEnds: false,
          autoPlay: hasSeveral,
          enableInfiniteScroll: hasSeveral,
        ),
      );
    });
  }
}

class _BannerCarousel extends ConsumerWidget {
  const _BannerCarousel({required this.banners, required this.onTap});
  final List<Banner> banners;
  final Function(int index) onTap;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Stack(
      children: [
        CarouselSlider.builder(
          itemCount: banners.length,
          itemBuilder:
              (BuildContext context, int itemIndex, int pageViewIndex) =>
                  InkWell(
            onTap: () => onTap(itemIndex),
            borderRadius: BorderRadius.circular(5.0),
            child: Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5.0),
              ),
              margin: const EdgeInsets.symmetric(horizontal: 5.0),
              clipBehavior: Clip.antiAlias,
              child: AppCachedNetworkImage(
                imageUrl: banners[itemIndex].bannerImage,
                fit: BoxFit.fitWidth,
              ),
            ),
          ),
          options: CarouselOptions(
              height: 160,
              autoPlay: true,
              scrollPhysics: const MagneticScrollPhysics(itemSize: 160),
              viewportFraction: 0.9,
              onPageChanged: (index, reason) =>
                  ref.read(carouselPageIndexProvider.notifier).state = index),
        ),
        Positioned(
            right: 0,
            left: 0,
            bottom: 8,
            child: CarouselDotsIndicator(dotsCount: banners.length))
      ],
    );
  }
}
