import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';

class BottomAppBarItem extends StatelessWidget {
  final String label;
  final String? iconPath;
  final VoidCallback? onTap;

  const BottomAppBarItem({required this.label, this.iconPath, this.onTap, super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 60,
      child: InkWell(
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        onTap: onTap,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: _selectIconWidget(),
            ),
            Text(
              label,
              textAlign: TextAlign.center,
              style: ApplicationTypography.poppinsMedium(12, ApplicationColors.lightGrey),
            ),
            const SizedBox(height: 4),
          ],
        ),
      ),
    );
  }

  Widget _selectIconWidget() {
    if (iconPath == null) return const SizedBox(height: 20);

    return SvgPicture.asset(iconPath ?? '');
  }
}
