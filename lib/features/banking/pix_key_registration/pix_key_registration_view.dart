import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../shared/components/rounded_button.dart';
import '../../../shared/utils/loading_notifier.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/svg_viewer.dart';

abstract class PixKeyRegistrationViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  bool get isFaceRecognitionLoading;

  String get pixKey;

  LoadingNotifier get loadingNotifier;

  Future<void> reloadData();
  Future<void> doFaceRecognition();
}

class PixKeyRegistrationView extends StatelessWidget {
  final PixKeyRegistrationViewModelProtocol viewModel;

  const PixKeyRegistrationView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: viewModel,
      child: DefaultNewScaffold(
        title: 'Registrar chave PIX',
        body: RefreshIndicator(
          onRefresh: viewModel.reloadData,
          child: LayoutBuilder(
            builder: (_, constraints) {
              return AnimatedBuilder(
                animation: viewModel.loadingNotifier,
                builder: (_, __) {
                  if (viewModel.isLoading) return const LoadingPlaceholder();

                  return Consumer<PixKeyRegistrationViewModelProtocol>(
                    builder: (context, viewModel, _) {
                      return Stack(
                        children: [
                          ListView(
                            padding: const EdgeInsets.symmetric(vertical: 120.0),
                            physics: const AlwaysScrollableScrollPhysics(),
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const SvgViewer(
                                      assetPath: Constants.icCheckPagePath,
                                      width: 124,
                                      height: 124,
                                      color: AppColors.blueHight,
                                    ),

                                    const SizedBox(height: 32.0),

                                    Text(
                                      'Registro da chave PIX',
                                      textAlign: TextAlign.center,
                                      style: AppFonts.golosTextSemiBold(14, AppColors.baseGrey),
                                    ),

                                    const SizedBox(height: 12.0),

                                    Text(
                                      'Precisamos registrar a chave PIX ${viewModel.pixKey} para que você possa realizar transferências e pagamentos.',
                                      textAlign: TextAlign.center,
                                      style: AppFonts.golosTextRegular(12, AppColors.baseGrey),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                          Positioned(
                            bottom: 32.0,
                            left: 16.0,
                            right: 16.0,
                            child: RoundedButton(
                              onPressed: viewModel.doFaceRecognition,
                              label: 'Realizar reconhecimento facial',
                              loading: viewModel.isFaceRecognitionLoading,
                              disabled: viewModel.isFaceRecognitionLoading,
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
