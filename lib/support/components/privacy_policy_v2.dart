import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/banking/models/terms.dart';
import '../../shared/components/rounded_button.dart';
import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';
import '../styles/application_colors.dart';
import '../utils/localize.dart';
import '../utils/svg_viewer.dart';
import 'custom_painter/rounded_bottom_path.dart';
import 'show_terms_modal.dart';
import 'terms_checkbox_v2.dart';

class PrivacyPolicyV2 extends StatefulWidget {
  final String title;
  final double? titleFontSize;
  final String? iconPath;
  final Function()? onComplete;
  final double? svgHeight;
  final List<Term> terms;

  const PrivacyPolicyV2({
    super.key,
    required this.title,
    required this.terms,
    this.titleFontSize,
    this.onComplete,
    this.iconPath,
    this.svgHeight,
  });

  @override
  State<PrivacyPolicyV2> createState() => _PrivacyPolicyState();
}

class _PrivacyPolicyState extends State<PrivacyPolicyV2> {
  final Map<int, bool> _checkboxValues = {};

  @override
  void initState() {
    super.initState();
    for (var term in widget.terms) {
      _checkboxValues[term.id] = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Container(
      color: AppColors.white01,
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.9,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _selectIconWidget(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: 26),
                      Text(
                        widget.title,
                        textAlign: TextAlign.center,
                        style: AppFonts.golosTextRegular(
                          widget.titleFontSize ?? 20,
                          AppColors.baseGreyBankingOnboardingText,
                        ),
                      ),
                      const SizedBox(height: 16),
                      ...widget.terms.map((term) => TermsCheckboxV2(
                            title: l10n.readAndAgreeLabel,
                            subtitle: '${term.kind} (v${term.version})',
                            onChange: (value) => _updateCheckboxState(term.id, value),
                            checkValue: _checkboxValues[term.id] ?? false,
                            onLinkTap: () => showTermsModal(context, term.kind, term.rawText),
                          )),
                      const SizedBox(height: 16),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 24),
                        child: RoundedButton(
                          label: l10n.toAcceptLabel,
                          disabled: !_validateCheckBox(),
                          onPressed: () {
                            if (_validateCheckBox()) {
                              widget.onComplete?.call();
                              context.pop();
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _selectIconWidget() {
    if (widget.iconPath == null) return const SizedBox.shrink();
    return ClipPath(
      clipper: RoundedBottomPath(),
      child: Container(
        width: double.infinity,
        color: ApplicationColors.white,
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: SizedBox(
          height: widget.svgHeight ?? 220,
          child: Padding(
            padding: const EdgeInsets.all(26),
            child: SvgViewer(assetPath: widget.iconPath!),
          ),
        ),
      ),
    );
  }

  bool _validateCheckBox() {
    return _checkboxValues.values.every((checked) => checked);
  }

  void _updateCheckboxState(int id, bool? value) {
    setState(() => _checkboxValues[id] = value ?? false);
  }
}
