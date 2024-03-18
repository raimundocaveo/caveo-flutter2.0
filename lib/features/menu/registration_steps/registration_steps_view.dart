import 'package:flutter/material.dart';

import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../../../support/utils/svg_viewer.dart';
import 'models/stage_registration.dart';

abstract class RegistrationStepsViewModelProtocol extends ChangeNotifier {
  bool get isEmpty;
  bool get isLoading;
  List<StageRegistration> get timelineStages;
  bool checkFinalPosition(int index);
  Future<void> onRefresh();
}

class RegistrationStepsView extends StatelessWidget {
  final RegistrationStepsViewModelProtocol viewModel;
  final int _index = 0;

  const RegistrationStepsView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Scaffold(
      backgroundColor: AppColors.baseBlue01,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 32),
            Row(
              children: [
                const SizedBox(width: 8),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.menu, color: AppColors.white),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Stack(
                    alignment: Alignment.centerLeft,
                    children: [
                      SizedBox(
                        height: 40,
                        child: ListView.separated(
                          physics: const BouncingScrollPhysics(),
                          scrollDirection: Axis.horizontal,
                          itemCount: 6,
                          itemBuilder: (_, index) {
                            return Padding(
                              padding: EdgeInsets.only(
                                left: index == 0 ? 16 : 0,
                                right: index == 5 ? 16 : 0,
                              ),
                              child: AspectRatio(
                                aspectRatio: 1 / 1,
                                child: OutlinedButton(
                                  onPressed: () {},
                                  style: OutlinedButton.styleFrom(
                                    padding: EdgeInsets.zero,
                                    shape: const CircleBorder(),
                                    side: const BorderSide(width: 2, color: AppColors.white),
                                    backgroundColor: AppColors.transparent,
                                    foregroundColor: AppColors.transparent,
                                  ),
                                  child: Text(
                                    index.toString(),
                                    textAlign: TextAlign.center,
                                    style: AppFonts.golosTextMedium(
                                      16,
                                      AppColors.white,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                          separatorBuilder: (_, __) {
                            return const SizedBox(
                              width: 56,
                              child: Divider(
                                thickness: 2,
                                color: AppColors.blueLightGrey,
                              ),
                            );
                          },
                        ),
                      ),
                      const ShadowSeparator(
                        width: 24,
                        height: 40,
                        color: AppColors.baseBlue01,
                        vertical: true,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Expanded(
              child: Stack(
                children: [
                  PageView.builder(
                    itemCount: 2,
                    itemBuilder: (context, index) {
                      return SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const SvgViewer(assetPath: Constants.imgHandReportPath),
                              const SizedBox(height: 24),
                              Text(
                                'Etapa 5',
                                style: AppFonts.golosTextMedium(16, AppColors.orange),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'Regularização da empresa',
                                style: AppFonts.golosTextBold(20, AppColors.white),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'Agora vamos para a segunda fase, vamos garantir que sua empresa esteja pronta para emitir notas fiscais.\n\nEste processo se divide em três passos e pode levar de 12 à 25 dias úteis a depender da cidade de abertura da empresa.',
                                style: AppFonts.golosTextRegular(16, AppColors.grey02),
                              ),
                              const SizedBox(height: 24),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  const ShadowSeparator(color: AppColors.baseBlue01),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ShadowSeparator extends StatelessWidget {
  final double? width;
  final double height;
  final Color color;
  final bool vertical;

  const ShadowSeparator({
    super.key,
    this.width,
    this.height = 24,
    this.color = AppColors.white,
    this.vertical = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      foregroundDecoration: BoxDecoration(
        gradient: LinearGradient(
          begin: vertical ? Alignment.centerLeft : Alignment.topCenter,
          end: vertical ? Alignment.centerRight : Alignment.bottomCenter,
          colors: [
            color,
            color.withOpacity(0.8),
            color.withOpacity(0.5),
            color.withOpacity(0),
          ],
        ),
      ),
    );
  }
}
