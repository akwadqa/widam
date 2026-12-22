import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../../../utils/utils.dart';
import '../../../../mubadara_pickup/presentation/mubadara_checkout/widgets/mubadara_checkout_section.dart';
import '../mubadara_item_controller.dart';
import '../mubadara_item_state.dart';
import 'mubadara_item_check_badge.dart';

/// The beneficiary's ID number and photos of both sides of the card.
class MubadaraItemQidSection extends ConsumerWidget {
  const MubadaraItemQidSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = S.of(context);
    final front = ref
        .watch(mubadaraItemControllerProvider.select((state) => state.qidFront));
    final back = ref
        .watch(mubadaraItemControllerProvider.select((state) => state.qidBack));
    final controller = ref.read(mubadaraItemControllerProvider.notifier);
    return MubadaraCheckoutSection(
      title: s.qidDetailsTitle,
      subtitle: s.qidDetailsSubtitle,
      isRequired: true,
      child: MubadaraCheckoutCard(
        color: AppColors.snowBlue,
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _FieldLabel(label: s.qidNumber),
            const SizedBox(height: 10),
            const _QidField(),
            const SizedBox(height: 14),
            _FieldLabel(label: s.qidPhoto),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _PhotoBox(
                    label: s.qidFrontSide,
                    photo: front,
                    onPicked: controller.setQidFront,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _PhotoBox(
                    label: s.qidBackSide,
                    photo: back,
                    onPicked: controller.setQidBack,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 2),
                  child: Icon(Icons.lock_outline_rounded,
                      size: 14, color: AppColors.slateGray),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(s.qidPrivacyNote,
                      style: AppTextStyles.medium12
                          .copyWith(color: AppColors.slateGray, height: 1.5)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        text: label,
        children: const [
          TextSpan(text: ' *', style: TextStyle(color: AppColors.crimson)),
        ],
      ),
      style: AppTextStyles.bold14.copyWith(color: AppColors.navyBlue),
    );
  }
}

class _QidField extends ConsumerStatefulWidget {
  const _QidField();

  @override
  ConsumerState<_QidField> createState() => _QidFieldState();
}

class _QidFieldState extends ConsumerState<_QidField> {
  late final TextEditingController _textController = TextEditingController(
      text: ref.read(mubadaraItemControllerProvider).qid);

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final (isComplete, hasError) = ref.watch(mubadaraItemControllerProvider
        .select((state) => (state.isQidComplete, state.hasQidError)));
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: hasError
          ? const BorderSide(color: AppColors.crimson, width: 1.5)
          : isComplete
              ? const BorderSide(color: AppColors.forestGreen, width: 1.5)
              : const BorderSide(color: AppColors.periwinkleGray),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // The number reads left to right in both languages.
        Directionality(
          textDirection: TextDirection.ltr,
          child: TextField(
            controller: _textController,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.done,
            maxLength: MubadaraItemState.qidLength,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              ArabicNumberInputFormatter(),
            ],
            onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
            onChanged: ref.read(mubadaraItemControllerProvider.notifier).setQid,
            style: AppTextStyles.bold18
                .copyWith(color: AppColors.navyBlue, letterSpacing: 2),
            decoration: InputDecoration(
              hintText: S.of(context).qidHint,
              hintStyle: AppTextStyles.bold18
                  .copyWith(color: AppColors.steelGray, letterSpacing: 0),
              counterText: '',
              filled: true,
              fillColor: Colors.white,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              border: border,
              enabledBorder: border,
              focusedBorder: border,
              suffixIcon: isComplete
                  ? const Center(
                      widthFactor: 1,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 14),
                        child: MubadaraItemCheckBadge(
                            size: 24, color: AppColors.forestGreen),
                      ),
                    )
                  : null,
            ),
          ),
        ),
        if (hasError) ...[
          const SizedBox(height: 10),
          Text(S.of(context).qidLengthError,
              style: AppTextStyles.bold12.copyWith(color: AppColors.crimson)),
        ],
      ],
    );
  }
}

/// One side of the card: a dashed box to add the photo, or the photo itself.
class _PhotoBox extends StatelessWidget {
  const _PhotoBox(
      {required this.label, required this.photo, required this.onPicked});

  final String label;
  final XFile? photo;
  final ValueChanged<XFile> onPicked;

  static const double _height = 128;
  static const Radius _radius = Radius.circular(16);
  static const double _maxPhotoWidth = 1600;

  Future<void> _pick(BuildContext context) async {
    final source = await showAdaptiveDialog<ImageSource>(
      context: context,
      builder: (context) => AlertDialog.adaptive(
        title: Text(S.of(context).pickImage),
        content: Text(S.of(context).pleaseSelectImageSource),
        actions: [
          TextButton(
            onPressed: () => context.maybePop(ImageSource.camera),
            child: Text(S.of(context).camera),
          ),
          TextButton(
            onPressed: () => context.maybePop(ImageSource.gallery),
            child: Text(S.of(context).gallery),
          ),
        ],
      ),
    );
    if (source == null) return;
    final photo = await ImagePicker()
        .pickImage(source: source, maxWidth: _maxPhotoWidth);
    if (photo != null && context.mounted) onPicked(photo);
  }

  @override
  Widget build(BuildContext context) {
    final photo = this.photo;
    return DottedBorder(
      borderType: BorderType.RRect,
      radius: _radius,
      padding: EdgeInsets.zero,
      strokeWidth: 1.5,
      dashPattern: photo == null ? const [4, 3] : const [1, 0],
      color: photo == null ? AppColors.poloBlue : AppColors.forestGreen,
      child: Material(
        color: Colors.white,
        borderRadius: const BorderRadius.all(_radius),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => _pick(context),
          child: ConstrainedBox(
            constraints: const BoxConstraints(
                minHeight: _height, minWidth: double.infinity),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: photo == null
                  ? _EmptyPhoto(label: label)
                  : _AddedPhoto(label: label, photo: photo),
            ),
          ),
        ),
      ),
    );
  }
}

class _EmptyPhoto extends StatelessWidget {
  const _EmptyPhoto({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 6,
      children: [
        const CircleAvatar(
          radius: 22,
          backgroundColor: AppColors.iceBlue,
          child: Icon(Icons.photo_camera_outlined,
              size: 22, color: AppColors.navyBlue),
        ),
        Text(label,
            style: AppTextStyles.bold13.copyWith(color: AppColors.navyBlue)),
        Text(S.of(context).qidPhotoHint,
            textAlign: TextAlign.center,
            style: AppTextStyles.medium11.copyWith(color: AppColors.slateGray)),
      ],
    );
  }
}

class _AddedPhoto extends StatelessWidget {
  const _AddedPhoto({required this.label, required this.photo});

  final String label;
  final XFile photo;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 6,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(7),
          child: Image.file(File(photo.path),
              width: 92, height: 56, cacheWidth: 276, fit: BoxFit.cover),
        ),
        Text(label,
            style: AppTextStyles.bold12.copyWith(color: AppColors.navyBlue)),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 4,
          children: [
            const Icon(Icons.check_rounded,
                size: 13, color: AppColors.forestGreen),
            Flexible(
              child: Text(S.of(context).qidPhotoAdded,
                  style: AppTextStyles.bold11
                      .copyWith(color: AppColors.forestGreen)),
            ),
          ],
        ),
      ],
    );
  }
}
