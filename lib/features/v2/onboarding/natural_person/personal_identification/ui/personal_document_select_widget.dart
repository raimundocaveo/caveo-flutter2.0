import 'package:flutter/widgets.dart';

import '../../../../../../design-system/tokens.dart';
import '../../../../../../support/styles/app_colors.dart';
import '../../../../../../support/utils/svg_viewer.dart';

class PersonalDocumentSelectWidget extends StatelessWidget {
  final String path;
  final String description;
  final bool isSelected;

  const PersonalDocumentSelectWidget({
    super.key,
    required this.path,
    required this.description,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color:
            isSelected ? Tokens.colors.brandGreen.s50 : AppColors.transparent,
        border: Border.all(
            color: isSelected
                ? Tokens.colors.brandGreen.s500
                : Tokens.colors.neutralLight.s600),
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
              style: Tokens.typography.heading02Medium.copyWith(
                  color: isSelected
                      ? Tokens.colors.brandGreen.s700
                      : Tokens.colors.neutralDark.s500))
        ],
      ),
    );
  }
}
