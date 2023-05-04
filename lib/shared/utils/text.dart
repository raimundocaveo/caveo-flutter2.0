import 'package:flutter/material.dart';

import '../../support/styles/app_colors.dart';
import '../../support/styles/app_fonts.dart';
import '../../support/styles/application_colors.dart';

class HideableText extends StatefulWidget {
  final String? data;
  final TextStyle? style;
  final TextAlign? textAlign;

  const HideableText({super.key, this.data, this.style, this.textAlign});

  @override
  _HideableTextState createState() => _HideableTextState();
}

class _HideableTextState extends State<HideableText> {
  bool visible = true;

  Widget get _buildToggleButton {
    return IconButton(
      icon: Icon(visible ? Icons.remove_red_eye : Icons.visibility_off, color: Colors.grey, size: 20),
      color: ApplicationColors.greenMainButton01,
      onPressed: () {
        setState(() => visible = !visible);
      },
    );
  }

  Widget get _selectWidget {
    if (visible) {
      return Text(widget.data ?? 'data', style: AppFonts.golosTextMedium(24, AppColors.darkGrey));
    }
    return Container(
      decoration:
          BoxDecoration(color: ApplicationColors.backgroundAppBarDefault, borderRadius: BorderRadius.circular(50)),
      child: const SizedBox(width: 95.0, height: 25),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.6,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [_selectWidget, _buildToggleButton],
      ),
    );
  }
}
