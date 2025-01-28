import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../shared/components/rounded_button.dart';
import '../../../shared/utils/loading_notifier.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../use_cases/get_bank_account_status_use_case.dart';
import 'account_opening_statuses_views/account_active_view.dart';
import 'account_opening_statuses_views/account_error_view.dart';
import 'account_opening_statuses_views/account_not_found_view.dart';
import 'account_opening_statuses_views/account_pending_contract_sign_view.dart';
import 'account_opening_statuses_views/account_pending_face_recogniton_view.dart';
import 'account_opening_statuses_views/account_pending_view.dart';

abstract class AccountOpeningViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  bool get isFaceRecognitionLoading;
  bool get isTermsOfServiceLoading;

  BankAccountStatusEnum get accountStatus;
  LoadingNotifier get loadingNotifier;

  Future<void> reloadData();
  Future<void> doFaceRecognition();

  void doActiveAccount();
  void doSignContract();
}

class AccountOpeningView extends StatelessWidget {
  final AccountOpeningViewModelProtocol viewModel;

  const AccountOpeningView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: viewModel,
      child: DefaultNewScaffold(
        title: 'Abertura de Conta Corrente',
        body: RefreshIndicator(
          onRefresh: viewModel.reloadData,
          child: LayoutBuilder(
            builder: (_, constraints) {
              return AnimatedBuilder(
                animation: viewModel.loadingNotifier,
                builder: (_, __) {
                  if (viewModel.isLoading) return const LoadingPlaceholder();

                  return Consumer<AccountOpeningViewModelProtocol>(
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
    switch (viewModel.accountStatus) {
      case BankAccountStatusEnum.notFound:
        return AccountNotFoundView(viewModel: viewModel);
      case BankAccountStatusEnum.pendingFaceRecognition:
        return AccountPendingFaceRecognitionView(viewModel: viewModel);
      case BankAccountStatusEnum.pendingContractSign:
        return AccountPendingContractSignView(viewModel: viewModel);
      case BankAccountStatusEnum.active:
        return AccountActiveView(viewModel: viewModel);
      case BankAccountStatusEnum.rejected:
      case BankAccountStatusEnum.error:
        return AccountErrorView(viewModel: viewModel);
      default:        
        return AccountPendingView(viewModel: viewModel);
    }
  }

  Widget _renderAction() {
    switch (viewModel.accountStatus) {
      case BankAccountStatusEnum.pendingFaceRecognition:
        return RoundedButton(
          onPressed: viewModel.doFaceRecognition,
          label: 'Iniciar verificação facial',
          loading: viewModel.isFaceRecognitionLoading,
          disabled: viewModel.isFaceRecognitionLoading,
        );
      case BankAccountStatusEnum.active:
        return RoundedButton(
          onPressed: viewModel.doActiveAccount,
          label: 'Voltar para o início',
        );
      case BankAccountStatusEnum.pendingContractSign:
        return RoundedButton(
          onPressed: viewModel.doSignContract,
          label: 'Assinar contrato',
          loading: viewModel.isTermsOfServiceLoading,
          disabled: viewModel.isTermsOfServiceLoading,
        );
      default:
        return const SizedBox();
    }
  }
}
