import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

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
    double messageFontSize = 14,
    double iconBackContainerSize = 36,
    double iconBackSize = 16,
    Color containerBackgroundColor = Colors.white,
    Color iconColor = const Color(0xFF2151C1),
    double radius = 23,
    double imgIze = 168,
    void Function()? onTapConfirmButton,
  }) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(radius),
            child: Container(
              color: containerBackgroundColor,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Align(
                      alignment: Alignment.topLeft,
                      child: Container(
                        width: iconBackContainerSize,
                        height: iconBackContainerSize,
                        decoration: BoxDecoration(
                          border: Border.all(color: iconColor.withAlpha(64)),
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.chevron_left),
                          iconSize: iconBackSize,
                          color: iconColor,
                          onPressed: () {
                            context.pop();
                          },
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),
                    
                    if (iconPath.isNotEmpty)
                      SizedBox(
                        width: imgIze,
                        height: imgIze,
                        child: SvgViewer(
                          assetPath: iconPath,
                        ),
                      ),

                    const SizedBox(height: 20),
                    
                    Padding(
                      padding: const EdgeInsets.only(left: 8, right: 8),
                      child: Text(
                      message,
                      textAlign: TextAlign.center,
                      style: AppFonts.golosTextRegular(
                        messageFontSize,
                        AppColors.lightGrey02,
                      ),
                    ),
                    ),

                    const SizedBox(height: 20),
                    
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
            ),
          ),
        );
      },
    );
  }
}
