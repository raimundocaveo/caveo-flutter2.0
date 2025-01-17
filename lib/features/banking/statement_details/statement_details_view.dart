import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../support/components/default_new_scaffold.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../models/statements.dart';

abstract class StatementDetailsViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  Statement? get statement;
  Future<void> reloadData();
  String get getTitle;
}

class StatementsView extends StatelessWidget {
  final StatementDetailsViewModelProtocol viewModel;

  const StatementsView({super.key, required this.viewModel});

  String formatDate(DateTime date) {
    return DateFormat('dd MMM yyyy - HH:mm:ss', 'pt_BR')
        .format(date)
        .toUpperCase()
        .replaceAll('.', '');
  }

  String formatCpfCnpj(String documentNumber) {
    if (documentNumber.length == 11) {
      // CPF Format: XXX.XXX.XXX-XX
      return '${documentNumber.substring(0, 3)}.${documentNumber.substring(3, 6)}.${documentNumber.substring(6, 9)}-${documentNumber.substring(9, 11)}';
    } else if (documentNumber.length == 14) {
      // CNPJ Format: XX.XXX.XXX/XXXX-XX
      return '${documentNumber.substring(0, 2)}.${documentNumber.substring(2, 5)}.${documentNumber.substring(5, 8)}/${documentNumber.substring(8, 12)}-${documentNumber.substring(12, 14)}';
    }
    return documentNumber; // Return as is if length doesn't match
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
                builder: (_, __) {
                  if (viewModel.isLoading) {
                    return const LoadingPlaceholder();
                  }

                  final statement = viewModel.statement;

                  if (statement == null) {
                    return const Center(
                        child: Text('Detalhes do extrato indisponíveis.'));
                  }

                  return ListView(
                    padding: const EdgeInsets.all(16.0),
                    children: [
                      Text(
                        viewModel.getTitle,
                        style: AppFonts.golosTextMedium(18, AppColors.darkGrey),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        formatDate(statement.transactedAt),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: 16),
                      _buildSection(
                        title: 'Valor',
                        content:
                            statement.transactionAmount.toDouble().toMoney(),
                      ),
                      _buildSection(
                        title: 'Tipo de transferência',
                        content: statement.type.transferTypePtBr,
                      ),
                      const Divider(
                        color: AppColors.baseGrayWithOpactity,
                        thickness: 0.3,
                      ),
                      const SizedBox(height: 4),
                      _buildTransferDetails(
                        title: 'Destino',
                        name: statement.transactionDetails?.receiverName ?? '',
                        documentNumber: statement
                                .transactionDetails?.receiverDocumentNumber ??
                            '',
                        bankAccountDigit: statement
                                .transactionDetails?.receiverDocumentNumber ??
                            '',
                        bankAccountBranch: statement
                                .transactionDetails?.receiverDocumentNumber ??
                            '',
                        bankAccountNumber: statement
                                .transactionDetails?.receiverDocumentNumber ??
                            '',
                      ),
                      const Divider(
                        color: AppColors.baseGrayWithOpactity,
                        thickness: 0.3,
                      ),
                      const SizedBox(height: 4),
                      _buildTransferDetails(
                        title: 'Origem',
                        name: statement.transactionDetails?.payerName ?? '',
                        documentNumber:
                            statement.transactionDetails?.payerDocumentNumber ??
                                '',
                        bankAccountDigit:
                            statement.transactionDetails?.payerAccountDigit ??
                                '',
                        bankAccountBranch:
                            statement.transactionDetails?.payerAccountBranch ??
                                '',
                        bankAccountNumber:
                            statement.transactionDetails?.payerAccountNumber ??
                                '',
                      ),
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

  Widget _buildSection({
    required String title,
    required String content,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: AppFonts.golosTextMedium(12, AppColors.baseGrayTitle),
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

  Widget _buildTransferDetails(
      {required String title,
      required String name,
      required String documentNumber,
      required String bankAccountDigit,
      required String bankAccountBranch,
      required String bankAccountNumber}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppFonts.golosTextMedium(16, AppColors.darkGrey),
        ),
        const SizedBox(height: 8),
        _buildSection(title: 'Nome', content: name),
        _buildSection(
          title: 'CPF / CNPJ',
          content: formatCpfCnpj(documentNumber),
        ),
        _buildSection(
            title: 'Agência', content: '$bankAccountBranch-$bankAccountDigit'),
        _buildSection(title: 'Conta', content: bankAccountNumber),
      ],
    );
  }
}
