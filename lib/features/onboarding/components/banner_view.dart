import 'package:flutter/material.dart';

import '../../../shared/components/gradient_button.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/svg_viewer.dart';

class BannerView extends StatelessWidget {
  final String title;
  final String description;
  final void Function()? onTapPreviousFormStep;
  final void Function()? onTapNextGroupQuestion;

  const BannerView({
    super.key,
    required this.title,
    required this.description,
    required this.onTapPreviousFormStep,
    required this.onTapNextGroupQuestion,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomRight,
          colors: [
            AppColors.blue,
            AppColors.baseBlue03,
          ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: AppColors.transparent,
          leading: IconButton(
            onPressed: onTapPreviousFormStep,
            icon: const SvgViewer(assetPath: Constants.icAngleLeftPath),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: GradientButton(
            flat: true,
            endColor: AppColors.green,
            flatColor: AppColors.green,
            startColor: AppColors.green,
            onPressed: onTapNextGroupQuestion,
            borderRadius: BorderRadius.circular(32),
            child: Text(
              'Vamos lá!',
              style: AppFonts.golosTextSemiBold(16, AppColors.white),
            ),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                alignment: Alignment.topRight,
                child: const SvgViewer(
                  assetPath: Constants.icCaveoLogoPath,
                ),
              ),
              const SizedBox(height: 44),
              const SvgViewer(
                assetPath: Constants.icCompletedPath,
              ),
              const SizedBox(height: 44),
              Text(
                title,
                style: AppFonts.golosTextSemiBold(24, AppColors.white01),
              ),
              const SizedBox(height: 36),

              // RichText(
              //   text: const TextSpan(
              //     children: <TextSpan>[
              //       TextSpan(
              //         text: "You don't have the votes.\n",
              //         style: TextStyle(
              //           color: Colors.brown,
              //         ),
              //       ),
              //       TextSpan(
              //         text: "You don't have the votes!\n",
              //         style: TextStyle(color: Colors.red),
              //       ),
              //       TextSpan(
              //         text: "You're gonna need congressional approval and you don't have the votes!\n",
              //         style: TextStyle(color: Colors.green),
              //       ),
              //     ],
              //   ),
              // )

              Text(
                description,
                style: AppFonts.golosTextRegular(16, AppColors.waterGrey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
