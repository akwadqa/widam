import 'package:auto_route/auto_route.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../common_widgets/app_cached_network_image.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../../layouts/presentation/banner/carousel_dots_indicator.dart';
import '../../../../tags/domain/tag/tag.dart';
import '../../../../tags/presentation/tags_dialog/tags_dialog.dart';
import '../../../domain/item_details/item_details.dart';

/// The soft blue top of the page: back button and photos, with the tags on
/// the photo.
class MubadaraItemHeader extends StatelessWidget {
  const MubadaraItemHeader({super.key, required this.item});

  final ItemDetails item;

  static const double imageHeight = 236;
  static const double imageRadius = 28;

  @override
  Widget build(BuildContext context) {
    final images = [for (final image in item.additionalImages) image.image];
    return MubadaraItemHeaderBackground(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _BackButton(),
          const SizedBox(height: 9),
          if (images.isNotEmpty)
            Container(
              height: imageHeight,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(imageRadius),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.navyBlue.withValues(alpha: 0.18),
                    blurRadius: 30,
                    offset: const Offset(0, 14),
                  ),
                ],
              ),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(imageRadius),
                    child: _Gallery(images: images),
                  ),
                  if (images.length > 1)
                    PositionedDirectional(
                      bottom: 8,
                      start: 0,
                      end: 0,
                      child: CarouselDotsIndicator(dotsCount: images.length),
                    ),
                  PositionedDirectional(
                    top: 12,
                    end: 12,
                    child: _Tags(tags: item.tags),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class MubadaraItemHeaderBackground extends StatelessWidget {
  const MubadaraItemHeaderBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(40)),
      child: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.hazeBlue, AppColors.snowBlue],
          ),
        ),
        child: CustomPaint(
          painter: const _BubblePainter(),
          child: Padding(
            padding: EdgeInsets.fromLTRB(
                16, MediaQuery.paddingOf(context).top + 12, 16, 32),
            child: child,
          ),
        ),
      ),
    );
  }
}

/// The white speech-bubble outline in the top corner of the header.
class _BubblePainter extends CustomPainter {
  const _BubblePainter();

  static const Offset _offset = Offset(-70, -40);
  static const double _scale = 1.1;

  @override
  void paint(Canvas canvas, Size size) {
    const radius = Radius.circular(80);
    final path = Path()
      ..moveTo(110, 20)
      ..arcToPoint(const Offset(66, 166.8), radius: radius, largeArc: true)
      ..lineTo(28, 182)
      ..lineTo(40, 144)
      ..arcToPoint(const Offset(110, 20), radius: radius)
      ..close();
    canvas
      ..translate(_offset.dx, _offset.dy)
      ..scale(_scale)
      ..drawPath(
        path,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..color = Colors.white.withValues(alpha: 0.9),
      );
  }

  @override
  bool shouldRepaint(_BubblePainter oldDelegate) => false;
}

class _BackButton extends StatelessWidget {
  const _BackButton();

  static const double _size = 44;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      elevation: 3,
      shadowColor: AppColors.navyBlue.withValues(alpha: 0.25),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: () => context.maybePop(),
        child: SizedBox.square(
          dimension: _size,
          child: Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 18,
            color: AppColors.navyBlue,
            semanticLabel: MaterialLocalizations.of(context).backButtonTooltip,
          ),
        ),
      ),
    );
  }
}

class _Gallery extends ConsumerWidget {
  const _Gallery({required this.images});

  final List<String> images;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (images.length == 1) {
      return AppCachedNetworkImage(imageUrl: images.first);
    }
    return CarouselSlider.builder(
      itemCount: images.length,
      itemBuilder: (context, index, _) => SizedBox.expand(
        child: AppCachedNetworkImage(imageUrl: images[index]),
      ),
      options: CarouselOptions(
        height: MubadaraItemHeader.imageHeight,
        viewportFraction: 1,
        onPageChanged: (index, _) =>
            ref.read(carouselPageIndexProvider.notifier).state = index,
      ),
    );
  }
}

/// Round tag icons, and coloured labels for the tags that are product labels.
class _Tags extends StatelessWidget {
  const _Tags({required this.tags});

  final List<Tag> tags;

  static const double _iconSize = 34;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 6,
      children: [
        for (final tag in tags)
          if (tag.productLabel == 1)
            _TagLabel(tag: tag)
          else if (tag.icon case final icon?)
            GestureDetector(
              onTap: () => showDialog<void>(
                context: context,
                builder: (_) => const AlertDialog(
                  contentPadding: EdgeInsets.zero,
                  content: TagsDialog(),
                ),
              ),
              child: Container(
                width: _iconSize,
                height: _iconSize,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: Colors.white,
                      width: 2,
                      strokeAlign: BorderSide.strokeAlignOutside),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.navyBlue.withValues(alpha: 0.15),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Semantics(
                  label: tag.title,
                  child: AppCachedNetworkImage(imageUrl: icon),
                ),
              ),
            ),
      ],
    );
  }
}

class _TagLabel extends StatelessWidget {
  const _TagLabel({required this.tag});

  final Tag tag;

  @override
  Widget build(BuildContext context) {
    final color = tag.color;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color != null ? AppColors.hexToColor(color) : AppColors.navyBlue,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(tag.title,
          style: AppTextStyles.bold12.copyWith(color: Colors.white)),
    );
  }
}
