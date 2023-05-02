import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../support/styles/app_colors.dart';
import '../../support/styles/app_fonts.dart';
import '../../support/styles/application_colors.dart';

class ToastAlerts {
  static SnackBar failureMessage({required String message}) {
    return SnackBar(
      content: SizedBox(
        height: 30,
        child: Row(
          children: [
            Stack(
              children: const [
                Icon(
                  Icons.circle,
                  color: Color(0xffffffff),
                ),
                Icon(
                  FontAwesomeIcons.circleExclamation,
                  color: ApplicationColors.error,
                ),
              ],
            ),
            const SizedBox(
              width: 9,
            ),
            Text(
              message,
              style: AppFonts.golosTextRegular(14, AppColors.white),
              textAlign: TextAlign.center,
            )
          ],
        ),
      ),
      behavior: SnackBarBehavior.fixed,
      backgroundColor: ApplicationColors.darkGrey,
      duration: const Duration(seconds: 3),
    );
  }

  static SnackBar successMessage({required String message}) {
    return SnackBar(
      content: SizedBox(
        height: 30,
        child: Row(
          children: [
            Stack(
              children: const [
                Icon(
                  Icons.circle,
                  color: Color(0xffffffff),
                ),
                Icon(
                  Icons.check_circle,
                  color: Color(0xff12C869),
                ),
              ],
            ),
            const SizedBox(
              width: 9,
            ),
            Text(
              message,
              style: AppFonts.golosTextRegular(14, AppColors.white),
              textAlign: TextAlign.center,
            )
          ],
        ),
      ),
      behavior: SnackBarBehavior.fixed,
      backgroundColor: ApplicationColors.darkGrey,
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
              const SizedBox(
                width: 9,
              ),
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
      backgroundColor: ApplicationColors.darkGrey,
      duration: const Duration(seconds: 3),
    );
  }

  Widget _getIcon(bool showIcon) {
    if (showIcon) {
      Stack(
        children: const [
          Icon(
            Icons.circle,
            color: Color(0xffffffff),
          ),
          Icon(
            Icons.info,
            color: Color(0xffff713c),
          ),
        ],
      );
    }
    return Container();
  }
}
