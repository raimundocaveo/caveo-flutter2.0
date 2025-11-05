import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../shared/components/rounded_button.dart';
import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';
import '../styles/application_colors.dart';
import '../utils/localize.dart';
import 'default_scroll_view.dart';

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
              
              const SizedBox(height: 16),
              SafeArea(
                child: RoundedButton(
                  label: l10n.toAcceptLabel,
                  disabled: !_validateCheckBox(),
                  onPressed: () {
                    context.pop();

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
}
