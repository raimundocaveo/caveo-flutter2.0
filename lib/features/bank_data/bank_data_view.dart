import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../support/components/default_new_scaffold.dart';
import '../../support/placeholders/loading_placeholder.dart';
import '../../support/styles/app_colors.dart';
import '../../support/styles/app_fonts.dart';
import '../../support/utils/localize.dart';

abstract class BankDataViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  String get pixKey;
  String get agency;
  String get account;
  String get accountDigit;
  String get bankName;

  String get thirdPartyOwnershipDayLimit;
  String get thirdPartyOwnershipDayLimitAvailable;
  String get thirdPartyOwnershipNightLimit;
  String get thirdPartyOwnershipNightLimitAvailable;

  Future<void> loadContent();

  void didTapCopyToClipboard(String text);
}

class BankDataView extends StatelessWidget {
  final BankDataViewModelProtocol viewModel;

  const BankDataView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return ChangeNotifierProvider<BankDataViewModelProtocol>.value(
      value: viewModel,
      child: AnimatedBuilder(
        animation: viewModel,
        builder: (_, _) {
          return DefaultNewScaffold(
            title: l10n.bankDataTitle,
            body: RefreshIndicator(
              onRefresh: viewModel.loadContent,
              child: AnimatedBuilder(
                animation: viewModel,
                builder: (_, _) {
                  if (viewModel.isLoading) return const LoadingPlaceholder();

                  return Consumer<BankDataViewModelProtocol>(
                    builder: (context, viewModel, _) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 30),
                        child: Column(
                          children: [
                            Expanded(
                              child: ListView(
                                physics: const AlwaysScrollableScrollPhysics(),
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 20,
                                    ),
                                    child: Text(
                                      'Dados Bancários',
                                      style: AppFonts.golosTextSemiBold(
                                        20,
                                        AppColors.baseGrayTitle,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 40),
                                  _buildDataCardWithCopy(
                                    context,
                                    'Chave Pix',
                                    viewModel.pixKey,
                                  ),
                                  const Divider(
                                    height: 40,
                                    thickness: 0.4,
                                    color: AppColors.baseGrayWithOpactity,
                                  ),
                                  _buildDataCard('Banco', viewModel.bankName),
                                  const Divider(
                                    height: 40,
                                    thickness: 0.4,
                                    color: AppColors.baseGrayWithOpactity,
                                  ),
                                  _buildDataCard('Agência', viewModel.agency),
                                  const Divider(
                                    height: 40,
                                    thickness: 0.4,
                                    color: AppColors.baseGrayWithOpactity,
                                  ),
                                  _buildDataCard(
                                    'Conta',
                                    '${viewModel.account}-${viewModel.accountDigit}',
                                  ),
                                  const SizedBox(height: 40),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 20,
                                    ),
                                    child: Text(
                                      'Limites de transferências',
                                      style: AppFonts.golosTextSemiBold(
                                        20,
                                        AppColors.baseGrayTitle,
                                      ),
                                    ),
                                  ),
                                  const Divider(
                                    height: 40,
                                    thickness: 0.4,
                                    color: AppColors.baseGrayWithOpactity,
                                  ),
                                  _buildDataCard(
                                    'Diurno',
                                    viewModel.thirdPartyOwnershipDayLimit,
                                  ),
                                  const Divider(
                                    height: 40,
                                    thickness: 0.4,
                                    color: AppColors.baseGrayWithOpactity,
                                  ),
                                  _buildDataCard(
                                    'Diurno disponível',
                                    viewModel
                                        .thirdPartyOwnershipDayLimitAvailable,
                                  ),
                                  const Divider(
                                    height: 40,
                                    thickness: 0.4,
                                    color: AppColors.baseGrayWithOpactity,
                                  ),
                                  _buildDataCard(
                                    'Noturno',
                                    viewModel.thirdPartyOwnershipNightLimit,
                                  ),
                                  const Divider(
                                    height: 40,
                                    thickness: 0.4,
                                    color: AppColors.baseGrayWithOpactity,
                                  ),
                                  _buildDataCard(
                                    'Noturno disponível',
                                    viewModel
                                        .thirdPartyOwnershipNightLimitAvailable,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDataCard(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: AppFonts.golosTextMedium(14, AppColors.grey01)),
          const SizedBox(height: 8),
          Text(
            value,
            overflow: TextOverflow.ellipsis,
            style: AppFonts.golosTextRegular(16, AppColors.baseGrayTitle),
          ),
        ],
      ),
    );
  }

  Widget _buildDataCardWithCopy(
    BuildContext context,
    String title,
    String value,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppFonts.golosTextMedium(14, AppColors.grey01)),
          Row(
            children: [
              Expanded(
                child: Text(
                  value,
                  overflow: TextOverflow.ellipsis,
                  style: AppFonts.golosTextRegular(16, AppColors.baseGrayTitle),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.copy, size: 20, color: AppColors.blue),
                onPressed: () => viewModel.didTapCopyToClipboard(value),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
