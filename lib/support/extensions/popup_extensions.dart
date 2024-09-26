import 'package:flutter/material.dart';

import '../../shared/components/rounded_button.dart';
import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';
import '../styles/application_colors.dart';
import '../utils/svg_viewer.dart';

extension PopUpExtension on State {
  void showDefaultPopUp({
    String iconPath = '',
    String message = '',
    String confirmButtonLabel = 'Ok',
    double buttonFontSize = 14,
    double titleFontSize = 18,
    void Function()? onTapConfirmButton,
  }) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            color: ApplicationColors.lightGrey03,
            child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Back button
                Align(
                  alignment: Alignment.topLeft,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
                
                const SizedBox(height: 10),

                // Icon
                if (iconPath.isNotEmpty)
                  SizedBox(
                    width: 100,
                    height: 100,
                    child:SvgViewer(
                      assetPath: iconPath,
                    ),
                  ),

                const SizedBox(height: 20),

                // Message
                Padding(
                  padding: const EdgeInsets.only(top: 16, left: 24, right: 24),
                  child: Text(
                    message,
                    textAlign: TextAlign.center,
                    style: AppFonts.golosTextRegular(
                      16,
                      AppColors.lightGrey02,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Confirm Button
                Padding(
                padding: const EdgeInsets.only(top: 16),
                child: RoundedButton(
                  onPressed: onTapConfirmButton,
                  label: confirmButtonLabel,
                  flatColor: ApplicationColors.greenMainButton01,
                ),
              ),
              ],
            ),
          ),
          )
        );
      },
    );
  }
}
