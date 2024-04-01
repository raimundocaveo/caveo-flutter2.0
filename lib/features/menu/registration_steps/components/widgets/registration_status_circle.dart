import 'package:flutter/material.dart';

import '../../../../../support/styles/app_colors.dart';
import '../../models/registration_status_enum.dart';

class RegistrationStatusCircle extends StatelessWidget {
  const RegistrationStatusCircle({
    super.key,
    required this.status,
  });

  final RegistrationStatusEnum status;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        border: Border.all(
          width: 2,
          color: status == RegistrationStatusEnum.complete ? AppColors.transparent : status.foregroundColor,
        ),
        borderRadius: BorderRadius.circular(100),
        color: status == RegistrationStatusEnum.complete ? AppColors.green : AppColors.transparent,
      ),
      child: status == RegistrationStatusEnum.complete ? const Icon(Icons.check, color: AppColors.white) : null,
    );
  }
}
