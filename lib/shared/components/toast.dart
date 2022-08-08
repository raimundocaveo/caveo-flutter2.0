import 'package:flutter/material.dart';

import '../../support/styles/application_colors.dart';
import '../../support/styles/application_typography.dart';

class ToastAlerts {
  static Widget successMessage({BuildContext context, String message}) {
    return SnackBar(
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(30))),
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
              message ?? 'Sucesso',
              style: ApplicationTypography.labelSnackBar,
              textAlign: TextAlign.center,
            )
          ],
        ),
      ),
      behavior: SnackBarBehavior.floating,
      backgroundColor: const Color(0xff39404A),
      duration: const Duration(seconds: 3),
    );
  }

  Widget alertMessage({BuildContext context, String message, bool showIcon}) {
    return SnackBar(
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(20))),
      content: SizedBox(
        height: 30,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _getIcon(showIcon),
              const SizedBox(
                width: 9,
              ),
              Text(
                message ?? 'Alerta',
                style: ApplicationTypography.labelLightButton,
                textAlign: TextAlign.center,
              )
            ],
          ),
        ),
      ),
      behavior: SnackBarBehavior.floating,
      backgroundColor: ApplicationColors.baseBlue01,
      duration: const Duration(seconds: 2),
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
