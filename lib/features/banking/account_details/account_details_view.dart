import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../shared/components/rounded_button.dart';
import '../../../shared/services/storage_service.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import 'account_details_view_model.dart';
import 'components/account_details_list_item.dart';

class AccountDetailsView extends StatefulWidget {
  const AccountDetailsView({super.key});

  @override
  State<AccountDetailsView> createState() => _AccountDetailsViewState();
}

class _AccountDetailsViewState extends State<AccountDetailsView> {
  final viewModel = AccountDetailsViewModel();

  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> setStorageActiveBankingAccount() async {
    final storage = Provider.of<StorageService>(context, listen: false);
    await storage.setSecureValue(
      key: Constants.activeBankingAccountStorage,
      value: 'true',
    );
  }

  Future<void> _bind() async {
    await viewModel.loadContent();
    await setStorageActiveBankingAccount();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: viewModel,
      child: Consumer<AccountDetailsViewModel>(
        builder: (context, viewModel, child) {
          return DefaultNewScaffold(
            title: 'Resumo da Conta',
            body: RefreshIndicator(
              onRefresh: viewModel.loadContent,
              child: AnimatedBuilder(
                animation: viewModel.loadingNotifier,
                builder: (_, _) {
                  if (viewModel.isLoading) return const LoadingPlaceholder();

                  return Column(
                    children: [
                      Expanded(
                        child: ListView(
                          padding: const EdgeInsets.all(25),
                          children: [
                            Text(
                              'Aqui estão os detalhes da sua nova conta!',
                              style: AppFonts.golosTextMedium(
                                20,
                                AppColors.baseGrey,
                              ),
                            ),

                            const SizedBox(height: 20),

                            Text(
                              'Esses são os dados para receber pelos seus '
                              'plantões. Não esqueça de atualizar sua chave '
                              'PIX e os dados das contas nos seus serviços',
                              style: AppFonts.golosTextRegular(
                                14,
                                AppColors.baseGrey,
                              ),
                            ),

                            const SizedBox(height: 24),

                            AccountDetailsListItem(
                              title: 'Chave Pix',
                              description:
                                  viewModel.bankInfo?.accountPixKey ??
                                  'Chave Pix não encontrada',
                              icon: Constants.icCopyPix,
                              borderColor: AppColors.blueHight,
                              iconStyle: const TextStyle(fontSize: 24),
                              onPressed: () => viewModel.copyPixKey(context),
                            ),

                            const SizedBox(height: 24),

                            AccountDetailsListItem(
                              title: 'Número da Conta',
                              description:
                                  viewModel.bankInfo?.accountNumber ??
                                  '000000000',
                              borderColor: AppColors.blueHight,
                            ),

                            const SizedBox(height: 24),

                            AccountDetailsListItem(
                              title: 'Agência',
                              description:
                                  viewModel.bankInfo?.accountBranch ?? '0000',
                              borderColor: AppColors.blueHight,
                            ),

                            const SizedBox(height: 24),

                            AccountDetailsListItem(
                              title: 'Nome do Banco',
                              description:
                                  viewModel.bankName ?? 'Banco não encontrado',
                              borderColor: AppColors.blueHight,
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(25),
                        child: RoundedButton(
                          onPressed: () => viewModel.onNextPressed(context),
                          label: 'Avançar',
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
