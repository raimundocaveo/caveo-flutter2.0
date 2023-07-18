import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../shared/components/rounded_button.dart';
import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';

class Finished extends StatelessWidget {
  final String title;
  final String message;
  final String? iconPath;
  final String labelButton;

  final VoidCallback? onTapButton;

  const Finished({
    super.key,
    this.iconPath,
    this.onTapButton,
    required this.title,
    required this.message,
    required this.labelButton,
  });

  Widget get _selectIconWidget {
    if (iconPath == null) return Container();
    return SvgPicture.asset(iconPath ?? '');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: WillPopScope(
        onWillPop: () async {
          return false;
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 2),
              const SizedBox(height: 32),
              _selectIconWidget,
              const SizedBox(height: 24),
              Text(
                title,
                textAlign: TextAlign.center,
                style: AppFonts.golosTextMedium(22, AppColors.darkGrey),
              ),
              const SizedBox(height: 32),
              Text(
                message,
                textAlign: TextAlign.center,
                style: AppFonts.golosTextMedium(18, AppColors.lightGrey02),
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
        ),
      ),
    );
  }
}
