import 'package:flutter/material.dart';

import '../../../../../design-system/tokens.dart';
import '../../../../../support/utils/constants.dart';
import '../../../../../support/utils/svg_viewer.dart';

class InvoiceDescriptionContainerWidget extends StatelessWidget {
  final String title;

  final List<Widget> children;

  const InvoiceDescriptionContainerWidget({
    super.key,
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const SvgViewer(
        assetPath: Constants.caveoAccent,
        width: 20,
        height: 7,
      ),
      SizedBox(
        height: Tokens.spacing.s8,
      ),
      Text(
        title,
        style: Tokens.typography.heading02Medium,
      ),
      SizedBox(
        height: Tokens.spacing.s24,
      ),
      ...children
    ]);
  }
}
