import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';
import 'package:flutter_svg/svg.dart';

import '../../shared/components/rounded_button.dart';
import '../styles/application_colors.dart';
import '../styles/application_typography.dart';
import '../utils/localize.dart';

class DefaultBottomSheet extends StatelessWidget {
  final String title;
  final String message;
  final String? iconPath;
  final bool hasDeleteButton;
  final String? confirmButtonLabel;

  final void Function()? onTapConfirmButton;
  final void Function() onTapCancelButton;

  const DefaultBottomSheet({
    super.key,
    this.iconPath,
    this.confirmButtonLabel,
    this.onTapConfirmButton,
    required this.title,
    required this.message,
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
    if (onTapConfirmButton == null) return Container();

    return RoundedButton(
      label: confirmButtonLabel ?? l10n.confirm,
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
              style: ApplicationTypography.poppinsMediumDarkGray(18),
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
              child: Text(l10n.cancel),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
