import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../generated/l10n.dart';
import '../../../../../theme/app_colors.dart';
import '../../../../../theme/app_text_styles.dart';
import '../../../../../utils/utils.dart';
import '../../../../cart/domain/cart/fulfilment/fulfilment_collector.dart';
import '../mubadara_checkout_controller.dart';
import 'mubadara_checkout_section.dart';

/// Who collects the pickup order: the customer, or someone else whose name
/// and QID are saved on the cart.
class MubadaraCheckoutCollector extends ConsumerStatefulWidget {
  const MubadaraCheckoutCollector({super.key, required this.collector});

  final FulfilmentCollector? collector;

  @override
  ConsumerState<MubadaraCheckoutCollector> createState() =>
      _MubadaraCheckoutCollectorState();
}

class _MubadaraCheckoutCollectorState
    extends ConsumerState<MubadaraCheckoutCollector> {
  /// Set when the customer picks "Someone else" before the details are
  /// saved, or chooses to edit saved details.
  bool _isEditingSomeoneElse = false;

  CollectorType? get _savedType => widget.collector?.collectorType;

  @override
  void didUpdateWidget(covariant MubadaraCheckoutCollector oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Saved, or switched back to "Me": the form is no longer needed.
    if (oldWidget.collector != widget.collector) {
      _isEditingSomeoneElse = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = ref.read(mubadaraCheckoutControllerProvider.notifier);
    final collector = widget.collector;
    final shownType =
        _isEditingSomeoneElse ? CollectorType.someoneElse : _savedType;
    return MubadaraCheckoutSection(
      title: S.of(context).whoCollects,
      isRequired: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _CollectorSegments(
            selected: shownType,
            onMe: () {
              setState(() => _isEditingSomeoneElse = false);
              controller.setCollectorMyself();
            },
            onSomeoneElse: () => setState(() => _isEditingSomeoneElse = true),
          ),
          if (_isEditingSomeoneElse) ...[
            const SizedBox(height: 12),
            _SomeoneElseForm(
              initialName: _savedType == CollectorType.someoneElse
                  ? collector?.name
                  : null,
              onSave: (name, qid) =>
                  controller.setCollectorSomeoneElse(name: name, qid: qid),
            ),
          ] else if (_savedType == CollectorType.someoneElse &&
              collector != null) ...[
            const SizedBox(height: 12),
            _SavedSomeoneElse(
              collector: collector,
              onEdit: () => setState(() => _isEditingSomeoneElse = true),
            ),
          ],
        ],
      ),
    );
  }
}

class _CollectorSegments extends StatelessWidget {
  const _CollectorSegments({
    required this.selected,
    required this.onMe,
    required this.onSomeoneElse,
  });

  final CollectorType? selected;
  final VoidCallback onMe;
  final VoidCallback onSomeoneElse;

  static const double _height = 54;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: _height,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.segmentBlue,
        borderRadius: BorderRadius.circular(_height / 2),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _Segment(
              icon: Icons.person_outline,
              label: S.of(context).collectorMe,
              isSelected: selected == CollectorType.myself,
              onTap: onMe,
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: _Segment(
              icon: Icons.people_outline,
              label: S.of(context).collectorSomeoneElse,
              isSelected: selected == CollectorType.someoneElse,
              onTap: onSomeoneElse,
            ),
          ),
        ],
      ),
    );
  }
}

class _Segment extends StatelessWidget {
  const _Segment({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final foreground = isSelected ? AppColors.navyBlue : AppColors.slateGray;
    return Material(
      color: isSelected ? Colors.white : Colors.transparent,
      elevation: isSelected ? 1 : 0,
      shadowColor: AppColors.navyBlue.withValues(alpha: 0.2),
      borderRadius: BorderRadius.circular(23),
      child: InkWell(
        borderRadius: BorderRadius.circular(23),
        onTap: isSelected ? null : onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 18, color: foreground),
            const SizedBox(width: 8),
            Flexible(
              child: Text(label,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bold14.copyWith(color: foreground)),
            ),
          ],
        ),
      ),
    );
  }
}

class _SomeoneElseForm extends StatefulWidget {
  const _SomeoneElseForm({required this.initialName, required this.onSave});

  final String? initialName;

  /// Returns whether the details were saved.
  final Future<bool> Function(String name, String qid) onSave;

  @override
  State<_SomeoneElseForm> createState() => _SomeoneElseFormState();
}

class _SomeoneElseFormState extends State<_SomeoneElseForm> {
  static const int _qidLength = 11;

  final _formKey = GlobalKey<FormState>();
  late final _nameController = TextEditingController(text: widget.initialName);
  final _qidController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _qidController.addListener(_onQidChanged);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _qidController
      ..removeListener(_onQidChanged)
      ..dispose();
    super.dispose();
  }

  void _onQidChanged() => setState(() {});

  bool get _isQidComplete => _qidController.text.length == _qidLength;

  Future<void> _save() async {
    final form = _formKey.currentState;
    if (form == null || !form.validate()) return;
    FocusManager.instance.primaryFocus?.unfocus();
    await widget.onSave(_nameController.text.trim(), _qidController.text);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.snowBlue,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.solitudeBlue),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _FieldLabel(label: S.of(context).collectorName),
            const SizedBox(height: 8),
            TextFormField(
              controller: _nameController,
              textInputAction: TextInputAction.next,
              textCapitalization: TextCapitalization.words,
              style: AppTextStyles.bold15.copyWith(color: AppColors.navyBlue),
              decoration: _decoration(),
              validator: (value) => (value == null || value.trim().isEmpty)
                  ? S.of(context).required
                  : null,
            ),
            const SizedBox(height: 12),
            _FieldLabel(label: S.of(context).collectorQid),
            const SizedBox(height: 8),
            TextFormField(
              controller: _qidController,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.done,
              textDirection: TextDirection.ltr,
              maxLength: _qidLength,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                ArabicNumberInputFormatter(),
              ],
              style: AppTextStyles.bold18
                  .copyWith(color: AppColors.navyBlue, letterSpacing: 2),
              decoration: _decoration(
                hintText: S.of(context).qidHint,
                suffixIcon: _isQidComplete
                    ? const Icon(Icons.check_circle,
                        color: AppColors.forestGreen)
                    : null,
              ),
              onFieldSubmitted: (_) => _save(),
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
            const SizedBox(height: 4),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 2),
                  child: Icon(Icons.info_outline,
                      size: 14, color: AppColors.slateGray),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(S.of(context).collectorIdReminder,
                      style: AppTextStyles.medium12
                          .copyWith(color: AppColors.slateGray)),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 46,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.navyBlue,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
                onPressed: _save,
                child: Text(S.of(context).saveCollector,
                    style: AppTextStyles.bold14.copyWith(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _decoration({String? hintText, Widget? suffixIcon}) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: AppColors.borderGray),
    );
    return InputDecoration(
      hintText: hintText,
      counterText: '',
      filled: true,
      fillColor: Colors.white,
      suffixIcon: suffixIcon,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: border,
      enabledBorder: border,
      focusedBorder: border.copyWith(
          borderSide: const BorderSide(color: AppColors.navyBlue, width: 1.5)),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(children: [
        TextSpan(text: label),
        const TextSpan(
            text: ' *', style: TextStyle(color: AppColors.crimson)),
      ]),
      style: AppTextStyles.bold14.copyWith(color: AppColors.navyBlue),
    );
  }
}

class _SavedSomeoneElse extends StatelessWidget {
  const _SavedSomeoneElse({required this.collector, required this.onEdit});

  final FulfilmentCollector collector;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final name = collector.name;
    final qid = collector.qid;
    return MubadaraCheckoutCard(
      color: AppColors.snowBlue,
      child: Row(
        children: [
          const Icon(Icons.badge_outlined, color: AppColors.navyBlue),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (name != null)
                  Text(name,
                      style: AppTextStyles.bold14
                          .copyWith(color: AppColors.navyBlue)),
                if (qid != null)
                  Text(qid,
                      textDirection: TextDirection.ltr,
                      style: AppTextStyles.medium13
                          .copyWith(color: AppColors.slateGray)),
              ],
            ),
          ),
          MubadaraCheckoutPillButton(
              label: S.of(context).edit, onPressed: onEdit),
        ],
      ),
    );
  }
}
