import 'package:flutter/material.dart';

import '../../../shared/utils/date_format_utils.dart';
import '../../../support/components/row_bottom.dart';
import '../../../support/extensions/widget_extension.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/styles/decorations/box_decorations.dart';
import '../../../support/utils/localize.dart';
import '../models/extract_review.dart';

abstract class ExtractViewModelProtocol extends ChangeNotifier {
  String get bank;
  bool get visible;
  String get agency;
  String get balance;
  bool get isLoading;
  String get account;
  Color get colorTransaction;

  List<ExtractReview> get extracts;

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
          if (viewModel.isLoading) return const LoadingPlaceholder();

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
                        child: Column(
                          children: [
                            const SizedBox(height: 60),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  l10n.balanceAvailableTitle,
                                  style: ApplicationTypography.poppinsSemiBold(28, ApplicationColors.white),
                                ),
                              ],
                            ),
                            const SizedBox(height: 15),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  viewModel.balance,
                                  style: ApplicationTypography.segoeBold(36, ApplicationColors.green),
                                ).placeholder(isLoading: viewModel.isLoading),
                                const SizedBox(width: 12),
                                InkWell(
                                  onTap: () => viewModel.setVisible(),
                                  child: Icon(viewModel.onTapHide(viewModel.visible), color: ApplicationColors.white),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      background: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        decoration: BoxDecorationApp.decorationCircular,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            const Divider(thickness: 0.10, color: ApplicationColors.white),
                            const SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Expanded(
                                  child: ResumeReportItem(
                                    title: l10n.bankLabel,
                                    subtitle: viewModel.bank,
                                    isLoading: viewModel.isLoading,
                                  ),
                                ),
                                Expanded(
                                  child: ResumeReportItem(
                                    title: l10n.accountLabel,
                                    subtitle: viewModel.account,
                                    isLoading: viewModel.isLoading,
                                  ),
                                ),
                                Expanded(
                                  child: ResumeReportItem(
                                    title: l10n.agencyLabel,
                                    subtitle: viewModel.agency,
                                    isLoading: viewModel.isLoading,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    Text(
                      l10n.lastTransactionsTitle.toUpperCase(),
                      style: ApplicationTypography.poppinsSemiBold(18, ApplicationColors.blackColor),
                    ),
                    ListView.builder(
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: viewModel.extracts.length,
                      itemBuilder: (_, index) {
                        return ListTile(
                          minLeadingWidth: 5,
                          horizontalTitleGap: 8,
                          title: Text(
                            viewModel.extracts[index].title,
                            style: ApplicationTypography.poppinsMedium(
                              14,
                              ApplicationColors.darkGray,
                            ),
                          ),
                          trailing: Text(
                            viewModel.extracts[index].leading,
                            style: ApplicationTypography.poppinsMedium(
                              14,
                              ApplicationColors.darkGray,
                            ),
                          ),
                          subtitle: Text(
                            DateFormatUtils.dMMMY(viewModel.extracts[index].subtitle.replaceAll('/', '-')) ?? '-',
                            style: ApplicationTypography.poppinsMedium(
                              12,
                              ApplicationColors.lightGrey,
                            ),
                          ),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                          leading: const Icon(Icons.straight, size: 30, color: ApplicationColors.green),
                        );
                      },
                    )
                  ],
                ),
              )
            ],
          );
        },
      ),
    );
  }
}
