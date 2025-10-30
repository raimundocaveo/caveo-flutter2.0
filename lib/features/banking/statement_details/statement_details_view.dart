import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../support/components/default_new_scaffold.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../models/statament.dart';

abstract class StatementDetailsViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  BaseTransaction? get statement;
  Future<void> reloadData();
  String get getTitle;
}

class StatementsView extends StatelessWidget {
  final StatementDetailsViewModelProtocol viewModel;

  const StatementsView({super.key, required this.viewModel});

  String formatDate(DateTime date) {
    return DateFormat(
      'dd MMM yyyy - HH:mm:ss',
      'pt_BR',
    ).format(date).toUpperCase().replaceAll('.', '');
  }

  String formatCpfCnpj(String documentNumber) {
    if (documentNumber.length == 11) {
      return '${documentNumber.substring(0, 3)}.${documentNumber.substring(3, 6)}.${documentNumber.substring(6, 9)}-${documentNumber.substring(9, 11)}';
    } else if (documentNumber.length == 14) {
      return '${documentNumber.substring(0, 2)}.${documentNumber.substring(2, 5)}.${documentNumber.substring(5, 8)}/${documentNumber.substring(8, 12)}-${documentNumber.substring(12, 14)}';
    }
    return documentNumber;
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: viewModel,
      child: DefaultNewScaffold(
        title: 'Comprovante',
        body: RefreshIndicator(
          onRefresh: () => viewModel.reloadData(),
          child: LayoutBuilder(
            builder: (_, constraints) {
              return AnimatedBuilder(
                animation: viewModel,
                builder: (_, _) {
                  if (viewModel.isLoading) {
                    return const LoadingPlaceholder();
                  }

                  final transaction = viewModel.statement;

                  if (transaction == null) {
                    return const Center(
                      child: Text('Detalhes do extrato indisponíveis.'),
                    );
                  }

                  return ListView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 24,
                    ),
                    children: [
                      Text(
                        viewModel.getTitle,
                        style: AppFonts.golosTextMedium(18, AppColors.darkGrey),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        formatDate(transaction.transactedAtBr),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: 16),
                      _buildSection(
                        title: 'Valor',
                        content: transaction.transactionAmount
                            .toDouble()
                            .toMoney(),
                      ),
                      if (transaction is Statement) ...[
                        _buildSection(
                          title: 'Tipo de transferência',
                          content: transaction.sourceSubtypeTranslationPtBr,
                        ),
                        const Divider(
                          color: AppColors.baseGrayWithOpactity,
                          thickness: 0.3,
                          height: 32,
                        ),
                        _buildTransferDetails(
                          title: 'Destino',
                          name: transaction.targetAccount.ownerName,
                          documentNumber:
                              transaction.targetAccount.ownerDocumentNumber,
                          bankAccountDigit:
                              transaction.targetAccount.accountDigit,
                          bankAccountBranch:
                              transaction.targetAccount.accountBranch,
                          bankAccountNumber:
                              transaction.targetAccount.accountNumber,
                        ),
                        const Divider(
                          color: AppColors.baseGrayWithOpactity,
                          thickness: 0.3,
                          height: 32,
                        ),
                        _buildTransferDetails(
                          title: 'Origem',
                          name: transaction.sourceAccount.ownerName,
                          documentNumber:
                              transaction.sourceAccount.ownerDocumentNumber,
                          bankAccountDigit:
                              transaction.sourceAccount.accountDigit,
                          bankAccountBranch:
                              transaction.sourceAccount.accountBranch,
                          bankAccountNumber:
                              transaction.sourceAccount.accountNumber,
                        ),
                        const Divider(
                          color: AppColors.baseGrayWithOpactity,
                          thickness: 0.3,
                          height: 32,
                        ),
                        _buildSection(
                          title: 'ID da transação',
                          content: transaction.transactionKey,
                        ),
                      ] else if (transaction is PayTaxes) ...[
                        _buildSection(
                          title: 'Beneficiário',
                          content: transaction.bankSlip.beneficiary.name,
                        ),
                        _buildSection(
                          title: 'CPF / CNPJ Beneficiário',
                          content: formatCpfCnpj(
                            transaction.bankSlip.beneficiary.documentNumber,
                          ),
                        ),
                        _buildBarCode(
                          title: 'Linha digitável',
                          content: transaction.bankSlip.digitableLine,
                        ),
                        const Divider(
                          color: AppColors.baseGrayWithOpactity,
                          thickness: 0.3,
                          height: 32,
                        ),
                        _buildSection(
                          title: 'Pagador',
                          content: transaction.bankSlip.payer.name,
                        ),
                        _buildSection(
                          title: 'CPF / CNPJ Pagador',
                          content: formatCpfCnpj(
                            transaction.bankSlip.payer.documentNumber,
                          ),
                        ),
                      ],
                      const SizedBox(height: 24),
                    ],
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildSection({required String title, required String content}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: AppFonts.golosTextSemiBold(12, AppColors.baseGrayTitle),
          ),
          Flexible(
            child: Text(
              content,
              textAlign: TextAlign.right,
              style: AppFonts.golosTextRegular(12, AppColors.baseGrayTitle),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBarCode({required String title, required String content}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppFonts.golosTextSemiBold(12, AppColors.baseGrayTitle),
          ),
          const SizedBox(height: 16),
          Text(
            content,
            style: AppFonts.golosTextRegular(12, AppColors.baseGrayTitle),
          ),
        ],
      ),
    );
  }

  Widget _buildTransferDetails({
    required String title,
    required String name,
    required String documentNumber,
    required String bankAccountDigit,
    required String bankAccountBranch,
    required String bankAccountNumber,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppFonts.golosTextMedium(16, AppColors.darkGrey)),
        const SizedBox(height: 8),
        _buildSection(title: 'Nome', content: name),
        _buildSection(
          title: 'CPF / CNPJ',
          content: formatCpfCnpj(documentNumber),
        ),
        _buildSection(
          title: 'Agência',
          content: '$bankAccountBranch-$bankAccountDigit',
        ),
        _buildSection(title: 'Conta', content: bankAccountNumber),
      ],
    );
  }
}
