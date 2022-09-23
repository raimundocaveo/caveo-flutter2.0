import 'package:flutter/material.dart';

import '../../../shared/utils/gradients.dart';
import '../../../support/components/custom_painter/background_paint.dart';
import '../../../support/placeholders/empty_placeholder.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/styles/decorations/box_decorations.dart';
import '../../../support/utils/localize.dart';
import 'components/step_timeline.dart';
import 'registration_steps_view_model.dart';

abstract class RegistrationStepsViewModelProtocol extends ChangeNotifier {
  bool get isEmpty;
  bool get isLoading;
  List<StageRegistration> get steps;

  Future<void> onRefresh();
}

class RegistrationStepsView<ViewModel extends RegistrationStepsViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const RegistrationStepsView({Key key, this.viewModel}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: Text(
          l10n.cadastralStatus,
          style: ApplicationTypography.appbarText,
        ),
        flexibleSpace: Container(decoration: CaveoGradients.baseGradient(context)),
      ),
      body: Stack(
        children: [
          Container(decoration: BoxDecorationApp.baseGradientBackground),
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
                            'Processo de abertura de empresa',
                            style: ApplicationTypography.poppinsSemiBoldDarkGray(18),
                          ),
                        ),
                        // const SizedBox(height: 10),
                        const Divider(),
                        ListView.builder(
                          shrinkWrap: true,
                          itemCount: viewModel.steps.length,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (_, index) {
                            return StepTimeline(
                              isFinal: index == viewModel.steps.length - 1 ? true : false,
                              label: viewModel.steps.elementAt(index).title,
                              state: viewModel.steps.elementAt(index).state,
                              icPath: viewModel.steps.elementAt(index).iconName,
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
