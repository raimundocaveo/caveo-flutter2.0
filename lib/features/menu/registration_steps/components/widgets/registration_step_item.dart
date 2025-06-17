import 'package:flutter/material.dart';

import '../../../../../design-system/tokens.dart';
import '../../../../../support/styles/app_colors.dart';
import '../../../../../support/styles/app_fonts.dart';
import '../../models/registration_status_enum.dart';
import 'registration_status_circle.dart';

class RegistrationStepItem extends StatelessWidget {
  const RegistrationStepItem({
    super.key,
    required this.name,
    required this.title,
    required this.status,
    this.onTap,
  });

  final String name;
  final String title;
  final RegistrationStatusEnum status;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      decoration: BoxDecoration(
        border: _border,
        color: _backgroundColor,
        borderRadius: const BorderRadius.all(Radius.circular(8)),
      ),
      child: InkWell(
        highlightColor: AppColors.transparent,
        onTap: onTap,
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name,
                      style: Tokens.typography.paragraph01Regular
                          .copyWith(color: status.color)),
                  const SizedBox(height: 8),
                  Text(title,
                      style: Tokens.typography.paragraph01Medium
                          .copyWith(color: Tokens.colors.brandWhite.s50)),
                ],
              ),
            ),
            const SizedBox(width: 8),
            RegistrationStatusCircle(
              borderColor: status == RegistrationStatusEnum.complete
                  ? AppColors.transparent
                  : status.color,
              backgroundColor: status == RegistrationStatusEnum.complete
                  ? status.color
                  : AppColors.transparent,
              isChecked: status == RegistrationStatusEnum.complete,
            ),
          ],
        ),
      ),
    );
  }

  Color get _backgroundColor {
    if (status == RegistrationStatusEnum.progress) {
      return AppColors.blueHighlight;
    }
    return Tokens.colors.brand.s800;
  }

  Border get _border {
    if (status == RegistrationStatusEnum.progress) {
      return Border(
        left: BorderSide(width: 4, color: status.color),
        top: BorderSide(color: status.color),
        bottom: BorderSide(color: status.color),
        right: BorderSide(color: status.color),
      );
    }
    return Border(left: BorderSide(width: 4, color: status.color));
  }
}
