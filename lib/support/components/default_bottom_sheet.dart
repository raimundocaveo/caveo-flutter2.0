import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';
import 'package:flutter_svg/svg.dart';

import '../../shared/components/rounded_button.dart';
import '../styles/application_colors.dart';
import '../styles/application_typography.dart';
import '../utils/localize.dart';

class DefaultBottomSheet extends StatelessWidget {
  final String? iconPath;
  final String title;
  final String message;
  final bool hasDeleteButton;

  final void Function() onTapConfirmButton;
  final void Function() onTapCancelButton;

  const DefaultBottomSheet({
    super.key,
    this.iconPath,
    required this.title,
    required this.message,
    required this.onTapConfirmButton,
    required this.onTapCancelButton,
    required this.hasDeleteButton,
  });

  Widget _mainButton(Localization l10n) {
    if (hasDeleteButton) {
      return RoundedButton(
        flat: true,
        label: l10n.deleteLabel,
        onPressed: onTapConfirmButton,
        flatTextColor: ApplicationColors.white,
        flatBorderColor: ApplicationColors.activeCancelButtonColor,
        flatColor: ApplicationColors.activeCancelButtonColor,
      );
    }
    return RoundedButton(
      label: l10n.confirm,
      onPressed: onTapConfirmButton,
    );
  }

  Widget get _selectIcon {
    if (iconPath == null) return Container();
    return SvgPicture.asset(iconPath ?? '');
  }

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
            _selectIcon,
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
            _mainButton(l10n),
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: onTapCancelButton,
              style: OutlinedButton.styleFrom(
                foregroundColor: ApplicationColors.baseBlue01,
                fixedSize: const Size.fromHeight(50),
                textStyle: ApplicationTypography.segoeSemiBoldDarkGray(17),
                backgroundColor: const Color.fromRGBO(233, 238, 246, 1),
                side: const BorderSide(color: ApplicationColors.baseBlue01),
                shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(25))),
              ),
              child: Text(l10n.cancel),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
