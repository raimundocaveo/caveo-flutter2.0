import 'package:flutter/material.dart';

import 'letsbank_bottom_sheet.dart';

class Finished extends StatelessWidget {
  final String? iconPath;
  final String title;
  final String message;
  final String labelButton;

  final void Function()? onTapButton;

  const Finished({
    super.key,
    this.iconPath,
    required this.title,
    required this.message,
    required this.labelButton,
    this.onTapButton,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: WillPopScope(
        onWillPop: () async {
          return false;
        },
        child: LetsbankBottomSheet(
          labelButton: labelButton,
          message: message,
          title: title,
          iconPath: iconPath,
          onTapButton: onTapButton,
        ),
      ),
    );
  }
}
