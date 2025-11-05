import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../shared/components/previous_button.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../home/home_factory.dart';
import '../use_cases/get_bank_account_status_use_case.dart';
import 'onboarding_banking_view_model.dart';
import 'screens/account_active.dart';
import 'screens/account_error.dart';
import 'screens/account_pending.dart';
import 'screens/account_pending_user.dart';

class OnboardingBankingView extends StatefulWidget {
  const OnboardingBankingView({super.key});

  @override
  State<OnboardingBankingView> createState() => _OnboardingBankingViewState();
}

class _OnboardingBankingViewState extends State<OnboardingBankingView> {
  final viewModel = OnboardingBankingViewModel();

  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> _bind() async {
    await viewModel.loadContent();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: viewModel,
      child: Consumer<OnboardingBankingViewModel>(
        builder: (context, viewModel, child) {
          return PopScope(
            canPop: false,
            onPopInvokedWithResult: (didPop, result) async {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                context.pushReplacement(HomeFactory.route);
              });
            },
            child: DefaultNewScaffold(
              title: 'Abra sua conta',
              goBackButton: PreviousButton(
                onTap: () async {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    context.pushReplacement(HomeFactory.route);
                  });
                },
              ),
              body: RefreshIndicator(
                onRefresh: viewModel.loadContent,
                child: AnimatedBuilder(
                  animation: viewModel.loadingNotifier,
                  builder: (_, _) {
                    if (viewModel.isLoading) return const LoadingPlaceholder();

                    return _renderContent();
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _renderContent() {
    switch (viewModel.bankingAccountStatus) {
      case BankAccountStatusEnum.pendingContractSign:
        return AccountPendingUser(viewModel: viewModel);
      case BankAccountStatusEnum.pendingFaceRecognition:
        return AccountPendingUser(viewModel: viewModel);
      case BankAccountStatusEnum.pending:
      case BankAccountStatusEnum.pendingAccountOpening:
      case BankAccountStatusEnum.pendingAccountOpeningConfirmation:
      case BankAccountStatusEnum.pendingOcr:
      case BankAccountStatusEnum.pendingLegalVerification:
      case BankAccountStatusEnum.pendingDocuments:
        return AccountPending(viewModel: viewModel);
      case BankAccountStatusEnum.active:
        return AccountActive(viewModel: viewModel);
      case BankAccountStatusEnum.error:
        return AccountError(viewModel: viewModel);
      default:
        return const SizedBox();
    }
  }
}
