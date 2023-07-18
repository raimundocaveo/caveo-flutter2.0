import 'package:flutter/material.dart';

import '../../support/styles/app_fonts.dart';
import '../../support/utils/svg_viewer.dart';

class DetailRow extends StatelessWidget {
  final String iconPath;
  final String title;
  final String body;
  final int? maxLines;
  final Widget? trailing;

  const DetailRow({
    super.key,
    required this.iconPath,
    required this.title,
    required this.body,
    this.maxLines,
    this.trailing,
  });

  Widget get _subtitleWidget {
    return Text(
      body,
      maxLines: maxLines,
      style: AppFonts.golosTextRegular(12, Colors.grey),
    );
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
