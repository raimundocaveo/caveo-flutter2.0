import 'package:flutter/material.dart';

import '../../shared/components/rounded_button.dart';
import '../../shared/utils/launch_url.dart';
import '../styles/application_colors.dart';
import '../styles/application_typography.dart';
import '../utils/constants.dart';
import '../utils/localize.dart';

class PrivacyPolicy extends StatefulWidget {
  final String title;
  final IconData icon;
  bool checkbox;

  PrivacyPolicy({
    super.key,
    required this.icon,
    required this.title,
    this.checkbox = false,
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Checkbox(
                  value: widget.checkbox,
                  onChanged: (value) => _setStateCheckBox(value ?? false),
                ),
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      children: [
                        WidgetSpan(
                          child: InkWell(
                            child: Text(
                              l10n.acceptedTermsOfUsePrivacyPolicyMessage,
                              style: ApplicationTypography.poppinsMediumLightGray02(14),
                            ),
                          ),
                        ),
                        WidgetSpan(
                          child: InkWell(
                            onTap: () => _openTermOfUser(Constants.termsOfUse),
                            child: Text(
                              l10n.termsOfUseMessage,
                              style: ApplicationTypography.poppinsSemiBold(14, ApplicationColors.baseBlue02),
                            ),
                          ),
                        ),
                        WidgetSpan(
                          child: Text(
                            l10n.andConnective,
                            style: ApplicationTypography.poppinsMediumLightGray02(14),
                          ),
                        ),
                        WidgetSpan(
                          child: InkWell(
                            onTap: () => _openTermOfUser(Constants.privacyPolicy),
                            child: Text(
                              l10n.privacyPolicy,
                              style: ApplicationTypography.poppinsSemiBold(14, ApplicationColors.baseBlue02),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            RoundedButton(
              label: l10n.toAcceptLabel,
              disabled: _validateCheckBox(widget.checkbox),
              onPressed: () => Navigator.pop(context, true),
            ),
            const SizedBox(height: 8)
          ],
        ),
      ),
    );
  }

  bool _validateCheckBox(bool check) {
    if (check) return false;
    return true;
  }

  void _openTermOfUser(String url) {
    LaunchUrl.launchInBrowser(url);
  }

  void _setStateCheckBox(bool value) {
    setState(() => widget.checkbox = value);
  }
}
