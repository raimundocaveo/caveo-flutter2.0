import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../shared/components/rounded_button.dart';
import '../styles/application_colors.dart';
import '../styles/application_typography.dart';
import '../utils/localize.dart';

class DefaultBottomSheet extends StatelessWidget {
  final String iconPath;
  final String title;
  final String message;

  final void Function() onTapConfirmButton;
  final void Function() onTapCancelButton;

  const DefaultBottomSheet({
    Key key,
    @required this.iconPath,
    @required this.title,
    @required this.message,
    @required this.onTapConfirmButton,
    @required this.onTapCancelButton,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 12),
            SvgPicture.asset(iconPath),
            const SizedBox(height: 16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: ApplicationTypography.poppinsMediumDarkGray(16),
            ),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: ApplicationTypography.poppinsMediumLightGray02(14),
            ),
            const SizedBox(height: 12),
            RoundedButton(
              label: l10n.confirm,
              onPressed: onTapConfirmButton,
            ),
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: onTapCancelButton,
              child: Text(l10n.cancel),
              style: OutlinedButton.styleFrom(
                foregroundColor: ApplicationColors.baseBlue01,
                fixedSize: const Size.fromHeight(50),
                textStyle: ApplicationTypography.segoeSemiBold(17),
                backgroundColor: const Color.fromRGBO(233, 238, 246, 1),
                side: const BorderSide(color: ApplicationColors.baseBlue01),
                shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(25))),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
