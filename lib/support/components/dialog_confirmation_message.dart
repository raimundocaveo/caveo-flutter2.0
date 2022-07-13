import 'package:flutter/material.dart';

import '../../shared/components/rounded_button.dart';
import '../../shared/utils/app_text_styles.dart';
import '../styles/decorations/box_decorations.dart';

class DialogConfirmMessage extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;
  final bool buttonEnable;
  final String textButtonCancel;
  final String textButtonConfirm;
  final void Function() onPressed;

  const DialogConfirmMessage({
    Key key,
    this.image,
    this.title,
    this.subtitle,
    this.onPressed,
    this.buttonEnable,
    this.textButtonCancel,
    this.textButtonConfirm,
  }) : super(key: key);

  Image get _imageIconConfirmWidget {
    if (image == null) {
      return Image.asset('assets/faturar.png');
    }
    return Image.asset(image);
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
            Text(title, style: TextStyles.titleLogin),
            const SizedBox(
              height: 5,
            ),
            Text(subtitle ?? '', style: TextStyles.labelReviews, textAlign: TextAlign.center),
            Column(
              children: [
                RoundedButton(label: textButtonConfirm, onPressed: onPressed),
                const SizedBox(height: 16),
                _buttonIsActive(context)
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buttonIsActive(BuildContext context) {
    if (buttonEnable) {
      return Container();
    }

    return RoundedButton(label: textButtonCancel, flat: true, onPressed: () => Navigator.pop(context));
  }
}
