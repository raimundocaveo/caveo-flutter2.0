import 'package:flutter/material.dart';

import '../../../support/components/row_bottom.dart';
import '../../../support/extensions/widget_extension.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/styles/decorations/box_decorations.dart';
import '../../../support/utils/localize.dart';

abstract class ExtractViewModelProtocol extends ChangeNotifier {
  String get bank;
  String get date;
  bool get visible;
  String get price;
  String get agency;
  String get balance;
  bool get isLoading;
  String get account;
  String get description;
  Color get colorTransaction;

  void loading();
  void setVisible();
  IconData onTapHide(bool visible);
  List<ListTile> generateItems({String? title, String? subtitle, String? trailing});
}

class ExtractView extends StatelessWidget {
  final ExtractViewModelProtocol viewModel;

  const ExtractView({super.key, required this.viewModel});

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
                  floating: true,
                  collapsedHeight: 330,
                  centerTitle: true,
                  title: Text(l10n.extractsTitle),
                  flexibleSpace: FlexibleSpaceBar(
                    background: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 36),
                      decoration: BoxDecorationApp.decorationCircular,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                l10n.balanceAvailableTitle,
                                style: ApplicationTypography.poppinsSemiBold(28, ApplicationColors.white),
                              ),
                              const SizedBox(width: 4),
                              const SizedBox(width: 8),
                              InkWell(
                                onTap: () => viewModel.setVisible(),
                                child: Icon(viewModel.onTapHide(viewModel.visible), color: ApplicationColors.white),
                              ),
                            ],
                          ),
                          const SizedBox(height: 15),
                          Text(viewModel.balance, style: ApplicationTypography.segoeBold(36, ApplicationColors.green))
                              .placeholder(isLoading: !viewModel.visible),
                          const SizedBox(height: 15),
                          const Divider(thickness: 0.10, color: ApplicationColors.white),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              ResumeReportItem(title: l10n.bankLabel, subtitle: viewModel.bank, isLoading: false),
                              ResumeReportItem(title: l10n.agencyLabel, subtitle: viewModel.agency, isLoading: false),
                              ResumeReportItem(title: l10n.accountLabel, subtitle: viewModel.account, isLoading: false),
                            ],
                          ),
                          const SizedBox(height: 16),
                          const Icon(Icons.keyboard_arrow_down, color: ApplicationColors.white, size: 38),
                          const SizedBox(height: 10),
                        ],
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Column(
                    children: [
                      const SizedBox(height: 10),
                      Text(
                        l10n.lastTransactionsTitle,
                        style: ApplicationTypography.poppinsSemiBold(20, ApplicationColors.blackColor),
                      ),
                      ListView(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        children: viewModel.generateItems(
                          subtitle: viewModel.date,
                          trailing: viewModel.price,
                          title: viewModel.description,
                        ),
                      )
                    ],
                  ),
                )
              ],
            );
          }),
    );
  }
}
