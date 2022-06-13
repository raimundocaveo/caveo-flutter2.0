import 'package:flutter/material.dart';

import '../../support/styles/colors/application_colors.dart';
import '../utils/app_text_styles.dart';

class ToastAlerts {
  static Widget successMessage({BuildContext context, String message}) {
    return SnackBar(
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(30))),
      content: Container(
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

  Widget alertMessage({BuildContext context, String message, bool showIcon}) {
    return SnackBar(
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(20))),
      content: Container(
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
                style: TextStyles.labelLightButton,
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

  Widget _getIcon(bool showIcon){
     if(showIcon){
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
