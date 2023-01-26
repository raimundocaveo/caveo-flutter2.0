import 'package:flutter/material.dart';

import '../../shared/utils/launch_url.dart';
import '../styles/application_colors.dart';
import '../styles/application_typography.dart';
import '../utils/constants.dart';

class TermsCheckbox extends StatelessWidget {
  final bool checkValue;
  final String title;
  final String subtitle;
  final void Function(bool? state)? onChange;

  const TermsCheckbox({
    Key? key,
    this.onChange,
    this.checkValue = false,
    required this.title,
    required this.subtitle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Checkbox(
          value: checkValue,
          onChanged: onChange,
        ),
        Expanded(
          child: Text.rich(
            TextSpan(
              text: title,
              style: ApplicationTypography.poppinsMediumLightGray02(14),
              children: [
                WidgetSpan(
                  child: InkWell(
                    onTap: () => _openTermOfUser(Constants.contractOfUse),
                    child: Text(
                      subtitle,
                      style: ApplicationTypography.poppinsSemiBold(
                        14,
                        ApplicationColors.baseBlue02,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _openTermOfUser(String url) {
    LaunchUrl.launchInBrowser(url);
  }
}
