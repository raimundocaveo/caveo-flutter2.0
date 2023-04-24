import 'package:flutter/material.dart';

import '../../support/styles/app_fonts.dart';
import '../utils/svg_viewer.dart';

class DetailRow extends StatelessWidget {
  final String iconPath;
  final String title;
  final String body;
  final Widget? trailing;

  const DetailRow({super.key, required this.iconPath, required this.title, required this.body, this.trailing});

  Widget get _subtitleWidget {
    //if (body == null) return Container();

    return Text(body, style: AppFonts.golosTextRegular(12, Colors.grey));
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      horizontalTitleGap: 0,
      leading: Padding(
        padding: const EdgeInsets.only(top: 8),
        child: SvgViewer(assetPath: iconPath),
      ),
      title: Padding(
        padding: const EdgeInsets.only(bottom: 4),
        child: Text(
          title,
          style: AppFonts.golosTextMedium(14, Colors.black),
        ),
      ),
      subtitle: _subtitleWidget,
      trailing: trailing,
    );
  }
}
