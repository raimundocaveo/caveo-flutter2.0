import 'package:flutter/material.dart';

import '../utils/app_text_styles.dart';

class SkipButton extends StatelessWidget {
  final Function onPressed;
  final String label;

  const SkipButton({Key key, @required this.onPressed, this.label = "Pular"}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: TextButton(
        style: TextButton.styleFrom(
          primary: Colors.black,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18.0)),
        ),
        onPressed: onPressed,
        child: Text(label, style: TextStyles.labelDestaque),
      ),
    );
  }
}
