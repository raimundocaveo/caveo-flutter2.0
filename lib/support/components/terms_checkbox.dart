import 'package:flutter/material.dart';

import '../../shared/utils/launch_url.dart';
import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';
import '../utils/constants.dart';

class TermsCheckbox extends StatelessWidget {
  final bool checkValue;
  final String title;
  final String subtitle;
  final void Function(bool? state)? onChange;
  final String link;

  const TermsCheckbox(
      {Key? key,
      this.onChange,
      this.checkValue = false,
      required this.title,
      required this.subtitle,
      required this.link})
      : super(key: key);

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
              style: AppFonts.golosTextMedium(14, AppColors.lightGrey02),
              children: [
                WidgetSpan(
                  child: InkWell(
                    onTap: () => _openTermOfUser(link),
                    child: Text(
                      subtitle,
                      style: AppFonts.golosTextSemiBold(
                        14,
                        AppColors.baseBlue02,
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
