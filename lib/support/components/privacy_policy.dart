import 'package:flutter/material.dart';

import '../../shared/components/rounded_button.dart';
import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';
import '../styles/application_colors.dart';
import '../utils/constants.dart';
import '../utils/localize.dart';
import 'default_scroll_view.dart';
import 'terms_checkbox.dart';

class PrivacyPolicy extends StatefulWidget {
  final String title;
  final IconData icon;
  final Function()? onComplete;

  const PrivacyPolicy({
    super.key,
    required this.icon,
    required this.title,
    this.onComplete,
  });

  @override
  State<PrivacyPolicy> createState() => _PrivacyPolicyState();
}

class _PrivacyPolicyState extends State<PrivacyPolicy> {
  bool checkboxTermsOfUse = false;
  bool checkboxPrivacyPolicy = false;
  bool checkboxContract = false;



  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return SizedBox(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: DefaultScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Icon(widget.icon, size: 80, color: ApplicationColors.baseBlue02),
              const SizedBox(height: 8),
              Text(
                widget.title,
                style: AppFonts.golosTextMedium(16, AppColors.darkGrey),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              TermsCheckbox(
                title: l10n.readAndAgreeLabel,
                subtitle: l10n.termsOfUseMessage,
                onChange: _updateCheckboxTermsOfuse,
                checkValue: checkboxTermsOfUse,
                link: Constants.termsOfUse,
              ),
              TermsCheckbox(
                title: l10n.readAndAgreeLabel,
                subtitle: l10n.privacyPolicyLabel,
                onChange: _updateCheckboxPrivacyPolicy,
                checkValue: checkboxPrivacyPolicy,
                link: Constants.privacyPolicy,
              ),
              TermsCheckbox(
                title: l10n.readAndAgreeLabel,
                subtitle: l10n.contractTermLabel,
                checkValue: checkboxContract,
                onChange: _updateCheckboxContract,
                link: Constants.contractOfUse,
              ),
              const SizedBox(height: 16),
              SafeArea(
                child: RoundedButton(
                  label: l10n.toAcceptLabel,
                  disabled: !_validateCheckBox(),
                  onPressed: () {
                    Navigator.of(context).pop();

                    if(!_validateCheckBox()) {
                      return;
                    }

                    widget.onComplete?.call();
                  },
                ),
              ),
              const SizedBox(height: 8)
            ],
          ),
        ),
      ),
    );
  }

  bool _validateCheckBox() {
    return checkboxContract && checkboxTermsOfUse && checkboxPrivacyPolicy;
  }

  void _updateCheckboxTermsOfuse(bool? value) {
    setState(() => checkboxTermsOfUse = value ?? false);
  }

  void _updateCheckboxPrivacyPolicy(bool? value) {
    setState(() => checkboxPrivacyPolicy = value ?? false);
  }

  void _updateCheckboxContract(bool? value) {
    setState(() => checkboxContract = value ?? false);
  }
}
