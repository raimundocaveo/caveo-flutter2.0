import 'package:flutter/material.dart';

import '../../../support/extensions/widget_extension.dart';
import '../../../support/placeholders/empty_placeholder.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/styles/decorations/box_decorations.dart';
import '../../../support/utils/localize.dart';
import '../componets/data_bank.dart';
import '../componets/header_balance.dart';
import '../componets/row_item.dart';

abstract class ExtractViewModelProtocol extends ChangeNotifier {
  String get bank;
  String get agency;
  bool get isVisible;
  String get account;
  String get balance;
  int get lengthList;
  bool get isLoading;
  bool get isListEmpty;

  void setVisible();
  String price(int index);
  bool isExpenses(int index);
  String description(int index);
  String formateDate(int index);
}

class ExtractView extends StatelessWidget {
  final ExtractViewModelProtocol viewModel;

  const ExtractView({super.key, required this.viewModel});

  Widget get _taxesListTransaction {
    final l10n = Localize.instance.l10n;

    if (!viewModel.isListEmpty) return EmptyPlaceholder(message: l10n.noTransactionMessage);

    return ListView.builder(
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      itemCount: viewModel.lengthList,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (_, index) {
        return RowItem(
          index: index,
          date: viewModel.formateDate(index),
          price: viewModel.price(index),
          title: viewModel.description(index),
          isExpenses: viewModel.isExpenses(index),
        );
      },
    ).placeholder(isLoading: viewModel.isLoading, height: 350);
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
                          style: ApplicationTypography.poppinsSemiBold(18, ApplicationColors.blackColor),
                        ).placeholder(isLoading: viewModel.isLoading),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: RowItem(
                        index: index,
                        price: viewModel.price(index),
                        date: viewModel.formateDate(index),
                        title: viewModel.description(index),
                        isExpenses: viewModel.isExpenses(index),
                      ),
                    );
                  },
                  childCount: viewModel.lengthList,
                ),
              )
            ],
          );
        },
      ),
    );
  }
}
