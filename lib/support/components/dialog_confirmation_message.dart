import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../design-system/ui/button.dart';
import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';
import '../styles/decorations/box_decorations.dart';

class DialogConfirmMessage extends StatelessWidget {
  final String? image;
  final String? title;
  final String? subtitle;
  final String? textButtonCancel;
  final String? textButtonConfirm;
  final void Function()? onPressed;
  final bool? isCancelButtonDisabled; 

  const DialogConfirmMessage({
    super.key,
    this.image,
    this.title,
    this.subtitle,
    this.onPressed,
    this.textButtonCancel,
    this.textButtonConfirm,
    this.isCancelButtonDisabled,
  });

  Image get _imageIconConfirmWidget {
    if (image == null) {
      return Image.asset('assets/faturar.png');
    }
    return Image.asset(image!);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: subtitle != null ? 420 : 320,
      decoration: BoxDecorationApp.containerTopRounded,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _imageIconConfirmWidget,
            const SizedBox(
              height: 16,
            ),
            Text(
              title ?? '',
              style: AppFonts.golosTextSemiBold(18, AppColors.darkGrey),
              textAlign: TextAlign.center,
            ),
            const SizedBox(
              height: 5,
            ),
            Text(
              subtitle ?? '',
              textAlign: TextAlign.center,
              style: AppFonts.golosTextMedium(14, AppColors.grey02),
            ),
            Column(
              children: [
                ButtonWidget(
                    text: textButtonConfirm ?? '', onPressed: onPressed),
                const SizedBox(height: 16),
                _cancelButtonWidget(context)
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _cancelButtonWidget(BuildContext context) {
    if (isCancelButtonDisabled ?? false) return Container();

    return TextButton(
      onPressed: () => context.pop(),
      child: Text(
        textButtonCancel ?? '',
        style: AppFonts.golosTextMedium(14, AppColors.darkGrey),
      ),
    );
  }
}
