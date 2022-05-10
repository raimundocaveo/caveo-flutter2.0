import 'package:flutter/material.dart';

import '../../core/styles/colors/colors_app.dart';

class CustomElevatedButton extends StatelessWidget {
  final String title;
  final void Function() onTap;

  const CustomElevatedButton({Key key, this.title, this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      child: Text(title),
      style: ElevatedButton.styleFrom(
        primary: ColorsApp.baseBlue01,
        onSurface: ColorsApp.baseBlue02,
        elevation: 2,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(22))),
      ),
    );
  }
}
