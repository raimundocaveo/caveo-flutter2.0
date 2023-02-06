import 'package:flutter/material.dart';

import '../styles/application_colors.dart';
import '../styles/application_typography.dart';
import '../utils/localize.dart';

class DefaultDialog extends StatelessWidget {
  final String content;
  final String headTitle;

  const DefaultDialog({
    super.key,
    required this.content,
    required this.headTitle,
  });

  Widget get _contentDialog {
    if (content.isEmpty) return Container();

    return Text(
      content,
      textAlign: TextAlign.justify,
      style: ApplicationTypography.poppinsRegularDarkGray(16),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      actionsPadding: EdgeInsets.zero,
      actions: [
        GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: Container(
            decoration: const BoxDecoration(
              color: ApplicationColors.baseBlue01,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
              gradient: LinearGradient(
                begin: Alignment.bottomLeft,
                end: Alignment.topRight,
                colors: [ApplicationColors.baseBlue01, ApplicationColors.baseBlue02],
              ),
            ),
            child: Row(
              children: [
                const Spacer(),
                SizedBox(
                  height: 60,
                  child: Center(
                    child: Text(
                      Localize.instance.l10n.closeLabel,
                      style: ApplicationTypography.segoeRegularShadow(
                        18,
                        ApplicationColors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                const Spacer(),
              ],
            ),
          ),
        ),
      ],
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(24))),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 8),
          Text(
            headTitle,
            style: ApplicationTypography.poppinsMediumDarkGray(18),
          ),
          const SizedBox(height: 16),
          const Divider(color: ApplicationColors.lightGrey01),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 16),
              _contentDialog,
              const SizedBox(height: 16),
            ],
          ),
        ],
      ),
    );
  }
}
