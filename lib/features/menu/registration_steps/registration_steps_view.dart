import 'package:flutter/material.dart';
import 'package:scroll_to_index/scroll_to_index.dart';

import '../../../support/placeholders/empty_placeholder.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../../../support/utils/svg_viewer.dart';
import 'models/stage_registration.dart';
import 'models/step_registration.dart';

abstract class RegistrationStepsViewModelProtocol extends ChangeNotifier {
  bool get isEmpty;
  bool get isLoading;

  AutoScrollController get scrollController;

  List<StageRegistration> get timelineStages;
  List<StepRegistration> get steps;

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
      backgroundColor: AppColors.blue01,
      body: SafeArea(
        child: AnimatedBuilder(
          animation: viewModel,
          builder: (context, __) {
            if (viewModel.isLoading) {
              return const LoadingPlaceholder();
            }

            if (viewModel.isEmpty) {
              return EmptyPlaceholder(message: l10n.youDoNotYetHaveRegistrationStatus);
            }

            return Column(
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
                              controller: viewModel.scrollController,
                              physics: const NeverScrollableScrollPhysics(),
                              scrollDirection: Axis.horizontal,
                              itemCount: viewModel.steps.length,
                              itemBuilder: (_, index) {
                                return AutoScrollTag(
                                  index: index,
                                  controller: viewModel.scrollController,
                                  key: ValueKey('progress_index_$index'),
                                  child: Padding(
                                    padding: EdgeInsets.only(
                                      left: index == 0 ? 16 : 0,
                                      right: index == (viewModel.steps.length - 1) ? 16 : 0,
                                    ),
                                    child: AspectRatio(
                                      aspectRatio: 1 / 1,
                                      child: OutlinedButton(
                                        onPressed: () {},
                                        style: OutlinedButton.styleFrom(
                                          padding: EdgeInsets.zero,
                                          shape: const CircleBorder(),
                                          side: BorderSide(
                                            width: 2,
                                            color: switch (viewModel.steps[index].registrationStatus) {
                                              RegistrationStatusEnum.progress => AppColors.white,
                                              _ => AppColors.transparent,
                                            },
                                          ),
                                          backgroundColor: switch (viewModel.steps[index].registrationStatus) {
                                            RegistrationStatusEnum.complete => AppColors.white15,
                                            RegistrationStatusEnum.incomplete => AppColors.white15,
                                            _ => AppColors.transparent,
                                          },
                                          foregroundColor: AppColors.transparent,
                                        ),
                                        child:
                                            viewModel.steps[index].registrationStatus != RegistrationStatusEnum.complete
                                                ? Text(
                                                    (index + 1).toString(),
                                                    textAlign: TextAlign.center,
                                                    style: AppFonts.golosTextMedium(
                                                      16,
                                                      viewModel.steps[index].registrationStatus ==
                                                              RegistrationStatusEnum.progress
                                                          ? AppColors.white
                                                          : AppColors.blue01,
                                                    ),
                                                  )
                                                : const Icon(Icons.check, color: AppColors.white),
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
                                    color: AppColors.white15,
                                  ),
                                );
                              },
                            ),
                          ),
                          const ShadowSeparator(
                            width: 24,
                            height: 40,
                            color: AppColors.blue01,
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
                        itemCount: viewModel.steps.length,
                        onPageChanged: (index) {
                          viewModel.scrollController.scrollToIndex(
                            index - 1,
                            preferPosition: AutoScrollPosition.begin,
                          );
                        },
                        itemBuilder: (context, index) {
                          final step = viewModel.steps[index];

                          return SingleChildScrollView(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 24),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  const SizedBox(height: 24),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 24),
                                    child: AspectRatio(
                                      aspectRatio: 1 / 1,
                                      child: Container(
                                        decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: AppColors.blueLightGrey,
                                        ),
                                        child: const SvgViewer(assetPath: Constants.imgHandReportPath),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 24),
                                  Text(
                                    step.name,
                                    style: AppFonts.golosTextMedium(
                                      16,
                                      switch (step.registrationStatus) {
                                        RegistrationStatusEnum.complete => AppColors.green,
                                        RegistrationStatusEnum.progress => AppColors.white07,
                                        RegistrationStatusEnum.incomplete => AppColors.yellow,
                                      },
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    step.title,
                                    style: AppFonts.golosTextBold(20, AppColors.white),
                                  ),
                                  const SizedBox(height: 12),
                                  Visibility(
                                    visible: step.description?.isNotEmpty ?? false,
                                    child: Text(
                                      step.description ?? '',
                                      style: AppFonts.golosTextRegular(16, AppColors.white07),
                                    ),
                                  ),
                                  const SizedBox(height: 32),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      const ShadowSeparator(color: AppColors.blue01),
                    ],
                  ),
                ),
              ],
            );
          },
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
