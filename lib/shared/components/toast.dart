import 'package:flutter/material.dart';

import '../utils/app_text_styles.dart';

class ToastAlerts {
  static Widget successMessage({BuildContext context, String message}) {
    return SnackBar(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(30))),
      content: Container(
        height: 30,
        child: Row(
          children: [
            Stack(
              children: [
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
            SizedBox(
              width: 9,
            ),
            Text(
              message ?? 'Sucesso',
              style: TextStyles.labelSnackBar,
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

  static Widget alertMessage({BuildContext context, String message}) {
    return SnackBar(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(30))),
      content: Container(
        height: 30,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Icon(
                    Icons.circle,
                    color: Color(0xffffffff),
                  ),
                  Icon(
                    Icons.info,
                    color: Color(0xffff713c),
                  ),
                ],
              ),
              SizedBox(
                width: 9,
              ),
              Text(
                message ?? 'Alerta',
                style: TextStyles.labelSnackBar,
                textAlign: TextAlign.center,
              )
            ],
          ),
        ),
      ),
      behavior: SnackBarBehavior.floating,
      backgroundColor: const Color(0xff39404A),
      duration: const Duration(seconds: 2),
    );
  }
}
