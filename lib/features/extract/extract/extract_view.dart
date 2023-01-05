import 'package:flutter/material.dart';

import '../../../models/transaction.dart';
import '../../../support/extensions/widget_extension.dart';
import '../../../support/placeholders/empty_placeholder.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/styles/decorations/box_decorations.dart';
import '../../../support/utils/localize.dart';
import '../componets/data_bank.dart';
import '../componets/header_balance.dart';
import '../componets/sliver_extract_list.dart';

abstract class ExtractViewModelProtocol extends ChangeNotifier {
  String get bank;
  String get agency;
  bool get isVisible;
  String get account;
  String get balance;
  int get lengthList;
  bool get isLoading;
  bool get isListEmpty;

  List<Transaction> get listOfProcessed;
  List<Transaction> get listOfProcessing;
  int get lenghtProcessingList;
  bool get isEmptyProcessingList;

  void setVisible();
  String price(int index, List<Transaction> transaction);
  bool isExpenses(int index, List<Transaction> transaction);
  String description(int index, List<Transaction> transaction);
  String formateDate(int index, List<Transaction> transaction);
}

class ExtractView extends StatelessWidget {
  final ExtractViewModelProtocol viewModel;

  const ExtractView({super.key, required this.viewModel});

  Widget get _taxesListTransaction {
    final l10n = Localize.instance.l10n;

    if (viewModel.isLoading) {
      return Container().sliverPlaceholder(isLoading: true, height: 350);
    }

    if (viewModel.isListEmpty) {
      return SliverToBoxAdapter(
        child: EmptyPlaceholder(message: l10n.noTransactionMessage),
      );
    }

    return SliverExtractList(
      viewModel: viewModel,
      count: viewModel.lengthList,
      list: viewModel.listOfProcessed,
      hasNotProcessed: false,
    );
  }

  Widget get _processingLabel {
    final l10n = Localize.instance.l10n;

    if (viewModel.isEmptyProcessingList) return const SliverToBoxAdapter();

    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      sliver: SliverList(
        delegate: SliverChildListDelegate(
          [
            const SizedBox(height: 20),
            Text(
              l10n.waiting,
              style: ApplicationTypography.poppinsSemiBold(16, ApplicationColors.darkGrey),
            ).placeholder(isLoading: viewModel.isLoading),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Scaffold(
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          return CustomScrollView(
            slivers: [
              SliverAppBar(
                pinned: true,
                expandedHeight: 280,
                collapsedHeight: 190,
                title: Text(l10n.extractsTitle),
                flexibleSpace: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    bottomRight: Radius.circular(12),
                    bottomLeft: Radius.circular(12),
                  ),
                  child: Container(
                    decoration: BoxDecorationApp.decorationCircular,
                    child: FlexibleSpaceBar(
                      expandedTitleScale: 1,
                      titlePadding: const EdgeInsets.symmetric(horizontal: 36),
                      title: SafeArea(
                        child: HeaderBalance(
                          balance: viewModel.balance,
                          onTap: viewModel.setVisible,
                          isVisible: viewModel.isVisible,
                          isLoading: viewModel.isLoading,
                          title: l10n.balanceAvailableTitle,
                        ),
                      ),
                      background: DataBank(
                        bank: viewModel.bank,
                        agency: viewModel.agency,
                        account: viewModel.account,
                        isLoading: viewModel.isLoading,
                      ),
                    ),
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverList(
                  delegate: SliverChildListDelegate(
                    [
                      const SizedBox(height: 20),
                      Center(
                        child: Text(
                          l10n.lastTransactionsTitle.toUpperCase(),
                          style: ApplicationTypography.poppinsSemiBold(18, ApplicationColors.baseBlue01),
                        ).placeholder(isLoading: viewModel.isLoading),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
              _processingLabel,
              SliverExtractList(
                viewModel: viewModel,
                count: viewModel.lenghtProcessingList,
                list: viewModel.listOfProcessing,
                hasNotProcessed: true,
              ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverList(
                  delegate: SliverChildListDelegate(
                    [
                      const SizedBox(height: 20),
                      Text(
                        l10n.extractAccomplishedTitle,
                        style: ApplicationTypography.poppinsSemiBold(16, ApplicationColors.darkGrey),
                      ).placeholder(isLoading: viewModel.isLoading),
                    ],
                  ),
                ),
              ),
              _taxesListTransaction,
            ],
          );
        },
      ),
    );
  }
}
