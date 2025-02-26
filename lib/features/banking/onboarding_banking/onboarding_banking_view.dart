import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../support/components/default_new_scaffold.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../use_cases/get_bank_account_status_use_case.dart';
import 'onboarding_banking_view_model.dart';

class OnboardingBankingView extends StatefulWidget {
  const OnboardingBankingView({ super.key });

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

  void _bind() {}

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: viewModel,
      child: Consumer<OnboardingBankingViewModel>(
        builder: (context, viewModel, child) {
          return DefaultNewScaffold(
            title: 'Abertura de conta',
            body: RefreshIndicator(
              onRefresh: () async {},
              child: AnimatedBuilder(
                animation: viewModel.loadingNotifier,
                builder: (_, __) {
                  if (viewModel.isLoading) return const LoadingPlaceholder();

                  return Padding(
                    padding: const EdgeInsets.only(top: 20.0),
                    child: Column(
                      children: [
                        Expanded(
                          child: ListView(
                            children: [],
                          ),
                        ),
                        SafeArea(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Column(
                              children: [
                                SizedBox(
                                  width: double.infinity,
                                  child: _renderAction(),
                                )
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _renderAction() {
    switch (viewModel.bankingAccountStatus) {
      case BankAccountStatusEnum.notFound:
        return const SizedBox();
      default:
        return const SizedBox();
    }
  }
} 
