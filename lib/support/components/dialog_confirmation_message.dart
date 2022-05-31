import 'package:flutter/material.dart';

import '../../shared/components/rounded_button.dart';
import '../../shared/screens/faturas/fatura_main.dart';
import '../../shared/utils/app_text_styles.dart';
import '../styles/decorations/box_decorations.dart';

class DialogConfirmMessage extends StatelessWidget {
  final String image;
  final String title;
  final bool isLoading;
  final String subtitle;
  final void Function() onPressed;
  final String textButtonCancel;
  final String textButtonConfirm;

  const DialogConfirmMessage({
    Key key,
    this.image,
    this.title,
    this.subtitle,
    this.onPressed,
    this.textButtonCancel,
    this.isLoading = false,
    this.textButtonConfirm,
  }) : super(key: key);

  Widget get _buildBody {
    if (!isLoading) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Image(image: AssetImage(image)),
          const SizedBox(
            height: 16,
          ),
          Text(title, style: TextStyles.titleLogin),
          const SizedBox(
            height: 5,
          ),
          Text(subtitle,
              style: TextStyles.labelReviews, textAlign: TextAlign.center),
          const SizedBox(height: 5),
          Column(
            children: [
              RoundedButton(label: textButtonConfirm, onPressed: onPressed),
              const SizedBox(height: 16),
              RoundedButton(
                  label: textButtonCancel, flat: true, onPressed: onPressed),
            ],
          ),
        ],
      );
    }
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 420,
      decoration: BoxDecorationApp.containerTopRounded,
      child: Padding(padding: const EdgeInsets.all(20), child: _buildBody),
    );
  }
}
