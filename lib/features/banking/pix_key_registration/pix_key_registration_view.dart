import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../shared/components/rounded_button.dart';
import '../../../shared/utils/loading_notifier.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../models/pix_key_authorization_status.dart';
import 'pix_key_registration_statuses_views/pix_key_registration_authorized_view.dart';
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
                              _renderContent(),                     
                            ],
                          ),
                          Positioned(
                            bottom: 32.0,
                            left: 16.0,
                            right: 16.0,
                            child: _renderAction(),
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
    debugPrint('viewModel.pixKeyAuthorizationStatus: ${viewModel.pixKeyAuthorizationStatus}');

    switch (viewModel.pixKeyAuthorizationStatus) {
      case PixKeyAuthorizationStatus.authorized:
        return PixKeyRegistrationAuthorizedView(viewModel: viewModel);
      case PixKeyAuthorizationStatus.notAuthorized:
        return PixKeyRegistrationNotAuthorizedView(viewModel: viewModel);
      default:        
        return PixKeyRegistrationPendingView(viewModel: viewModel);
    }
  }

  Widget _renderAction() {
    switch (viewModel.pixKeyAuthorizationStatus) {
      case PixKeyAuthorizationStatus.notAuthorized:
        return RoundedButton(
          onPressed: viewModel.doFaceRecognition,
          label: 'Iniciar verificação facial',
          loading: viewModel.isFaceRecognitionLoading,
          disabled: viewModel.isFaceRecognitionLoading,
        );
      case PixKeyAuthorizationStatus.authorized:
        return RoundedButton(
          onPressed: viewModel.didTapApprovedAccountAction,
          label: 'Prosseguir com sua transferência',
        );
      default:
        return const SizedBox();
    }
  }
}
