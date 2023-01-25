// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import '../../shared/components/rounded_button.dart';
import '../styles/application_colors.dart';
import '../styles/application_typography.dart';
import '../utils/localize.dart';
import 'terms_checkbox.dart';

class PrivacyPolicy extends StatefulWidget {
  final String title;
  final IconData icon;
  bool checkboxTermsOfUse;
  bool checkboxPrivacyPolicy;
  bool checkboxContract;

  PrivacyPolicy({
    super.key,
    required this.icon,
    required this.title,
    this.checkboxTermsOfUse = false,
    this.checkboxPrivacyPolicy = false,
    this.checkboxContract = false,
  });

  @override
  State<PrivacyPolicy> createState() => _PrivacyPolicyState();
}

class _PrivacyPolicyState extends State<PrivacyPolicy> {
  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return SizedBox(
      height: 380,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Icon(widget.icon, size: 80, color: ApplicationColors.baseBlue02),
            const SizedBox(height: 8),
            Text(
              widget.title,
              style: ApplicationTypography.poppinsMediumDarkGray(16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            TermsCheckbox(
              title: l10n.readAndAgreeLabel,
              subtitle: l10n.termsOfUseMessage,
              onChange: _updateCheckboxTermsOfuse,
              checkValue: widget.checkboxTermsOfUse,
            ),
            TermsCheckbox(
              title: l10n.readAndAgreeLabel,
              subtitle: l10n.privacyPolicyLabel,
              onChange: _updateCheckboxPrivacyPolicy,
              checkValue: widget.checkboxPrivacyPolicy,
            ),
            TermsCheckbox(
              title: l10n.readAndAgreeLabel,
              subtitle: l10n.contractTermLabel,
              checkValue: widget.checkboxContract,
              onChange: _updateCheckboxContract,
            ),
            const SizedBox(height: 18),
            SafeArea(
              child: RoundedButton(
                label: l10n.toAcceptLabel,
                disabled: !_validateCheckBox(),
                onPressed: () => Navigator.pop(context, true),
              ),
            ),
            const SizedBox(height: 8)
          ],
        ),
      ),
    );
  }

  bool _validateCheckBox() {
    return widget.checkboxContract && widget.checkboxTermsOfUse && widget.checkboxPrivacyPolicy;
  }

  void _updateCheckboxTermsOfuse(bool? value) {
    setState(() => widget.checkboxTermsOfUse = value ?? false);
  }

  void _updateCheckboxPrivacyPolicy(bool? value) {
    setState(() => widget.checkboxPrivacyPolicy = value ?? false);
  }

  void _updateCheckboxContract(bool? value) {
    setState(() => widget.checkboxContract = value ?? false);
  }
}
