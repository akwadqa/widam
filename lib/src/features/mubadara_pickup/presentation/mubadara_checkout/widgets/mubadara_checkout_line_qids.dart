import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../common_widgets/app_cached_network_image.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../../../utils/utils.dart';
import '../../../../items/domain/item_details/item_details.dart';
import '../mubadara_checkout_controller.dart';
import 'mubadara_checkout_section.dart';

/// The lines that still need a lamb QID. Each one opens a sheet to enter the
/// number and attach its photo.
class MubadaraCheckoutLineQids extends StatelessWidget {
  const MubadaraCheckoutLineQids({super.key, required this.items});

  /// The cart lines listed in `rows_missing_qid`.
  final List<ItemDetails> items;

  @override
  Widget build(BuildContext context) {
    return MubadaraCheckoutSection(
      title: S.of(context).lineQidTitle,
      subtitle: S.of(context).lineQidMissing,
      isRequired: true,
      child: Column(
        children: [
          for (final item in items) ...[
            _LineQidCard(item: item),
            const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }
}

class _LineQidCard extends StatelessWidget {
  const _LineQidCard({required this.item});

  final ItemDetails item;

  static const double _imageSize = 48;

  @override
  Widget build(BuildContext context) {
    final image = item.additionalImages.firstOrNull?.image;
    final row = item.row;
    return MubadaraCheckoutCard(
      color: AppColors.amberTint,
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: image != null
                ? AppCachedNetworkImage(
                    imageUrl: image, width: _imageSize, height: _imageSize)
                : const SizedBox.square(
                    dimension: _imageSize,
                    child: ColoredBox(color: AppColors.snowBlue)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(item.websiteItemName,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.bold14.copyWith(color: AppColors.navyBlue)),
          ),
          if (row != null)
            MubadaraCheckoutPillButton(
              label: S.of(context).addQid,
              onPressed: () => showAdaptiveModalBottomSheet<void>(
                context: context,
                builder: (_) => _LineQidSheet(row: row, item: item),
              ),
            ),
        ],
      ),
    );
  }
}

class _LineQidSheet extends ConsumerStatefulWidget {
  const _LineQidSheet({required this.row, required this.item});

  final String row;
  final ItemDetails item;

  @override
  ConsumerState<_LineQidSheet> createState() => _LineQidSheetState();
}

class _LineQidSheetState extends ConsumerState<_LineQidSheet> {
  static const int _qidLength = 11;

  final _formKey = GlobalKey<FormState>();
  final _qidController = TextEditingController();
  XFile? _photo;
  bool _showPhotoError = false;

  @override
  void dispose() {
    _qidController.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto() async {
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
    final photo = await ImagePicker().pickImage(source: source);
    if (photo == null || !mounted) return;
    setState(() {
      _photo = photo;
      _showPhotoError = false;
    });
  }

  Future<void> _save() async {
    final isQidValid = _formKey.currentState?.validate() ?? false;
    final photo = _photo;
    if (photo == null) setState(() => _showPhotoError = true);
    if (!isQidValid || photo == null) return;
    FocusManager.instance.primaryFocus?.unfocus();
    final saved = await ref
        .read(mubadaraCheckoutControllerProvider.notifier)
        .setLineQid(row: widget.row, qid: _qidController.text, file: photo);
    if (saved && mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final photo = _photo;
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: AppColors.borderGray),
    );
    return Material(
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
            16, 20, 16, 20 + MediaQuery.viewInsetsOf(context).bottom),
        child: SafeArea(
          top: false,
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(S.of(context).lineQidTitle,
                    style: AppTextStyles.bold17
                        .copyWith(color: AppColors.navyBlue)),
                const SizedBox(height: 4),
                Text(widget.item.websiteItemName,
                    style: AppTextStyles.medium13
                        .copyWith(color: AppColors.slateGray)),
                const SizedBox(height: 16),
                Text(S.of(context).qidNumber,
                    style: AppTextStyles.bold14
                        .copyWith(color: AppColors.navyBlue)),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _qidController,
                  autofocus: true,
                  keyboardType: TextInputType.number,
                  textDirection: TextDirection.ltr,
                  maxLength: _qidLength,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    ArabicNumberInputFormatter(),
                  ],
                  style: AppTextStyles.bold18
                      .copyWith(color: AppColors.navyBlue, letterSpacing: 2),
                  decoration: InputDecoration(
                    hintText: S.of(context).qidHint,
                    counterText: '',
                    border: border,
                    enabledBorder: border,
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return S.of(context).required;
                    }
                    if (value.length != _qidLength) {
                      return S.of(context).mustBeElevenDigits;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                Text(S.of(context).qidPhoto,
                    style: AppTextStyles.bold14
                        .copyWith(color: AppColors.navyBlue)),
                const SizedBox(height: 8),
                InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: _pickPhoto,
                  child: Container(
                    height: 72,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      color: AppColors.snowBlue,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: _showPhotoError
                            ? AppColors.crimson
                            : photo != null
                                ? AppColors.forestGreen
                                : AppColors.borderGray,
                      ),
                    ),
                    child: Row(
                      children: [
                        if (photo != null)
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.file(File(photo.path),
                                width: 48, height: 48, fit: BoxFit.cover),
                          )
                        else
                          const Icon(Icons.badge_outlined,
                              color: AppColors.navyBlue),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            photo != null
                                ? S.of(context).qidAttached
                                : S.of(context).pickImage,
                            style: AppTextStyles.bold13.copyWith(
                                color: photo != null
                                    ? AppColors.forestGreen
                                    : AppColors.navyBlue),
                          ),
                        ),
                        const Icon(Icons.photo_camera_outlined,
                            color: AppColors.navyBlue),
                      ],
                    ),
                  ),
                ),
                if (_showPhotoError) ...[
                  const SizedBox(height: 6),
                  Text(S.of(context).required,
                      style: AppTextStyles.medium12
                          .copyWith(color: AppColors.crimson)),
                ],
                const SizedBox(height: 20),
                SizedBox(
                  height: 50,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.navyBlue,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                    ),
                    onPressed: _save,
                    child: Text(S.of(context).save,
                        style:
                            AppTextStyles.bold16.copyWith(color: Colors.white)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
