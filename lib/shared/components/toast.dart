import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../support/styles/app_colors.dart';
import '../../support/styles/app_fonts.dart';

class ToastAlerts {
  static SnackBar failureMessage({required String message}) {
    return SnackBar(
      content: Row(
        children: [
          const Stack(
            children: [
              Icon(
                Icons.circle,
                color: AppColors.white,
              ),
              Icon(
                FontAwesomeIcons.circleExclamation,
                color: AppColors.error,
              ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              message,
              style: AppFonts.golosTextRegular(14, AppColors.white),
              textAlign: TextAlign.start,
            ),
          ),
        ],
      ),
      behavior: SnackBarBehavior.fixed,
      backgroundColor: AppColors.darkGrey,
      duration: const Duration(seconds: 3),
    );
  }

  static SnackBar successMessage({required String message}) {
    return SnackBar(
      content: Row(
        children: [
          const Stack(
            children: [
              Icon(
                Icons.circle,
                color: AppColors.white,
              ),
              Icon(
                Icons.check_circle,
                color: AppColors.green,
              ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              message,
              style: AppFonts.golosTextRegular(14, AppColors.white),
              textAlign: TextAlign.start,
            ),
          ),
        ],
      ),
      behavior: SnackBarBehavior.fixed,
      backgroundColor: AppColors.darkGrey,
      duration: const Duration(seconds: 3),
    );
  }

  SnackBar alertMessage({required String message, bool? showIcon}) {
    return SnackBar(
      content: SizedBox(
        height: 30,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (showIcon != null) _getIcon(showIcon),
              const SizedBox(width: 8),
              Text(
                message,
                style: AppFonts.golosTextSemiBold(14, AppColors.white),
                textAlign: TextAlign.center,
              )
            ],
          ),
        ),
      ),
      behavior: SnackBarBehavior.fixed,
      backgroundColor: AppColors.darkGrey,
      duration: const Duration(seconds: 3),
    );
  }

  Widget _getIcon(bool showIcon) {
    if (showIcon) {
      const Stack(
        children: [
          Icon(
            Icons.circle,
            color: AppColors.white,
          ),
          Icon(
            Icons.info,
            color: AppColors.orange,
          ),
        ],
      );
    }
    return Container();
  }
}
