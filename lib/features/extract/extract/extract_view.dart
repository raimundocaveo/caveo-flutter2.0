import 'package:flutter/material.dart';

import '../../../models/transaction.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../../support/extensions/string_formatter.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/localize.dart';
import '../componets/card_bank.dart';
import '../componets/extract_item.dart';

abstract class ExtractViewModelProtocol with ChangeNotifier {
  String get bank;
  String get agency;
  String get account;
  String get balance;
  bool get visible;
  bool get isLoading;
  List<Transaction> get transactions;

  void ontap();
}

class ExtractView extends StatelessWidget {
  final ExtractViewModelProtocol viewModel;

  const ExtractView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultNewScaffold(
      title: l10n.extractsTitle,
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          if (viewModel.isLoading) return const LoadingPlaceholder();
          return Column(
            children: [
              CardBank(
                value: viewModel.balance,
                agency: viewModel.agency,
                account: viewModel.account,
                bank: viewModel.bank,
                onTap: viewModel.ontap,
                isVisible: viewModel.visible,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Text(
                  l10n.lastTransactionsTitle,
                  style: AppFonts.golosTextSemiBold(16, AppColors.darkGrey04),
                ),
              ),
              Expanded(child: _buildList())
            ],
          );
        },
      ),
    );
  }

  Widget _buildList() {
    if (viewModel.transactions.isEmpty) {
      final l10n = Localize.instance.l10n;

      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 44),
        child: Text(
          l10n.noTransactionMessage,
          style: AppFonts.golosTextMedium(16, AppColors.grey),
        ),
      );
    }
    return CustomScrollView(
      slivers: [
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              return Column(
                children: [
                  ExtractItem(
                    date: viewModel.transactions[index].date.formatDateString(),
                    type: viewModel.transactions[index].type,
                    title: viewModel.transactions[index].title,
                    value: viewModel.transactions[index].value.toMoney(),
                  ),
                  const Divider(),
                ],
              );
            },
            childCount: viewModel.transactions.length,
          ),
        ),
      ],
    );
  }
}
