import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../shared/components/rounded_button.dart';
import '../../../shared/utils/loading_notifier.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../home/home_factory.dart';
import '../models/pix_key_authorization_status.dart';
import 'pix_key_registration_statuses_views/pix_key_registration_authorized_view.dart';
import 'pix_key_registration_statuses_views/pix_key_registration_error_view.dart';
import 'pix_key_registration_statuses_views/pix_key_registration_not_authorized.dart';
import 'pix_key_registration_statuses_views/pix_key_registration_pending_view.dart';

abstract class PixKeyRegistrationViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  bool get isFaceRecognitionLoading;

  String get pixKey;
  PixKeyAuthorizationStatus get pixKeyAuthorizationStatus;

  LoadingNotifier get loadingNotifier;

  Future<void> reloadData();
  Future<void> doFaceRecognition();
  
  void didTapApprovedAccountAction();
}

class PixKeyRegistrationView extends StatelessWidget {
  final PixKeyRegistrationViewModelProtocol viewModel;

  const PixKeyRegistrationView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: viewModel,
      child: DefaultNewScaffold(
        title: 'Abra sua conta',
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
                            padding: const EdgeInsets.only(bottom: 120.0),
                            physics: const AlwaysScrollableScrollPhysics(),
                            children: [
                              _renderContent(),                     
                            ],
                          ),
                          Positioned(
                            bottom: 32.0,
                            left: 16.0,
                            right: 16.0,
                            child: _renderAction(context),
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

  StatelessWidget _renderContent() {
    switch (viewModel.pixKeyAuthorizationStatus) {
      case PixKeyAuthorizationStatus.authorized:
        return PixKeyRegistrationAuthorizedView(viewModel: viewModel);
      case PixKeyAuthorizationStatus.notAuthorized:
        return PixKeyRegistrationNotAuthorizedView(viewModel: viewModel);
      case PixKeyAuthorizationStatus.error:
        return PixKeyRegistrationErrorView(viewModel: viewModel);
      default:        
        return PixKeyRegistrationPendingView(viewModel: viewModel);
    }
  }

  Widget _renderAction(BuildContext context) {
    switch (viewModel.pixKeyAuthorizationStatus) {
      case PixKeyAuthorizationStatus.notAuthorized:
        return RoundedButton(
          onPressed: viewModel.doFaceRecognition,
          label: 'Iniciar verificação facial',
          loading: viewModel.isFaceRecognitionLoading,
          disabled: viewModel.isFaceRecognitionLoading,
        );
      case PixKeyAuthorizationStatus.pending:
        return RoundedButton(
          onPressed: () => Navigator.of(context).popUntil((route) => route.settings.name == HomeFactory.route),
          label: 'Voltar para Início',
        );
      case PixKeyAuthorizationStatus.authorized:
        return Column(
          children: [
            RoundedButton(
              onPressed: viewModel.didTapApprovedAccountAction,
              label: 'Ir para transferências',
            ),
            const SizedBox(height: 12.0),
            RoundedButton(
              onPressed: () => Navigator.of(context).popUntil((route) => route.settings.name == HomeFactory.route),
              label: 'Voltar para Início',
              flatColor: AppColors.transparent,
              flatTextColor: AppColors.green,
              flatBorderColor: AppColors.green,
            ),
          ],
        );
      case PixKeyAuthorizationStatus.error:
        return RoundedButton(
          onPressed: () {},
          label: 'Tentar novamente',
        );
      default:
        return const SizedBox();
    }
  }
}
