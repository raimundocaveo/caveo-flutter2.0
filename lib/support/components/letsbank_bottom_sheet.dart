import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../shared/components/rounded_button.dart';
import '../styles/application_typography.dart';

class LetsbankBottomSheet extends StatelessWidget {
  final String? iconPath;
  final String title;
  final String message;
  final String labelButton;

  final void Function()? onTapButton;

  const LetsbankBottomSheet({
    super.key,
    this.iconPath,
    this.onTapButton,
    required this.title,
    required this.message,
    required this.labelButton,
  });

  Widget get _selectIcon {
    if (iconPath == null) return Container();
    return SvgPicture.asset(iconPath ?? '');
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(flex: 2),
          const SizedBox(height: 32),
          _selectIcon,
          const SizedBox(height: 24),
          Text(
            title,
            textAlign: TextAlign.center,
            style: ApplicationTypography.poppinsMediumDarkGray(22),
          ),
          const SizedBox(height: 32),
          Text(
            message,
            textAlign: TextAlign.center,
            style: ApplicationTypography.poppinsMediumLightGray02(18),
          ),
          const SizedBox(height: 32),
          const Spacer(),
          RoundedButton(
            label: labelButton,
            onPressed: onTapButton,
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}
