import 'package:flutter/material.dart';

import '../../../support/components/custom_painter/background_paint.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/placeholders/empty_placeholder.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/decorations/box_decorations.dart';
import '../../../support/utils/localize.dart';
import '../../home/home_factory.dart';
import 'components/step_timeline.dart';
import 'models/stage_registration.dart';

abstract class RegistrationStepsViewModelProtocol extends ChangeNotifier {
  bool get isEmpty;
  bool get isLoading;
  List<StageRegistration> get timelineStages;
  bool checkFinalPosition(int index);
  Future<void> onRefresh();
}

class RegistrationStepsView<ViewModel extends RegistrationStepsViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const RegistrationStepsView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultNewScaffold(
      onTap: () {
        Navigator.pushNamed(context, HomeFactory.route);
      },
      title: l10n.cadastralStatusTitle,
      body: Stack(
        children: [
          Container(
            width: double.maxFinite,
            height: double.maxFinite,
            decoration: BoxDecorationApp.containerTopRounded,
            child: CustomPaint(painter: BackgroundPaint()),
          ),
          AnimatedBuilder(
            animation: viewModel,
            builder: (_, __) {
              if (viewModel.isLoading) {
                return const LoadingPlaceholder();
              }

              if (viewModel.isEmpty) {
                return EmptyPlaceholder(message: l10n.youDoNotYetHaveRegistrationStatus);
              }

              return RefreshIndicator(
                onRefresh: viewModel.onRefresh,
                child: AnimatedBuilder(
                  animation: viewModel,
                  builder: (_, __) {
                    return ListView(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      children: [
                        const SizedBox(height: 20),
                        Align(
                          child: Text(
                            l10n.companyOpeningProcessTitle,
                            style: AppFonts.golosTextSemiBold(18, AppColors.darkGrey),
                          ),
                        ),
                        const Divider(),
                        ListView.builder(
                          shrinkWrap: true,
                          itemCount: viewModel.timelineStages.length,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (_, index) {
                            return StepTimeline(
                              isEndTimeline: viewModel.checkFinalPosition(index),
                              label: viewModel.timelineStages.elementAt(index).title,
                              state: viewModel.timelineStages.elementAt(index).state,
                              icPath: viewModel.timelineStages.elementAt(index).iconName,
                            );
                          },
                        )
                      ],
                    );
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
