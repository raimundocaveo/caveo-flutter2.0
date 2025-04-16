import 'package:flutter/widgets.dart';

import '../../../../../support/utils/svg_viewer.dart';

class PersonalDocumentSelectWidget extends StatelessWidget {
  const PersonalDocumentSelectWidget(
      {super.key, required this.path, required this.description});

  final String path;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFD1D5DB)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          SizedBox(
            height: 80,
            width: 80,
            child: SvgViewer(assetPath: path),
          ),
          const SizedBox(height: 18),
          Text(
            textAlign: TextAlign.center,
            description,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          )
        ],
      ),
    );
  }
}
