import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../../../shared/components/dots_separator.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/localize.dart';
import '../component/expansion_tile/expansion_tile_view.dart';

abstract class MonthClosureViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  String get totalLiquid;
  String get totalRevenue;
  String get totalExpenses;
  bool get isLoadingButton;

  ExpansionTileViewModelProtocol get expansionExpensesViewModel;
  ExpansionTileViewModelProtocol get expansionRevenueViewModel;

  void didTapPayNow();
}

class MonthClosureView<ViewModel extends MonthClosureViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const MonthClosureView({super.key, required this.viewModel});

  Widget get _labelButton {
    final l10n = Localize.instance.l10n;

    if (viewModel.isLoadingButton) {
      return FittedBox(
        child: SpinKitThreeBounce(
          size: 30,
          color: Colors.white.withAlpha(100),
        ),
      );
    }

    return Text(l10n.payNowLabel, style: ApplicationTypography.segoeRegularWhite(17));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultNewScaffold(
      title: l10n.reviewPaymentTitle,
      body: Padding(
        padding: const EdgeInsets.only(top: 12),
        child: AnimatedBuilder(
          animation: viewModel,
          builder: (_, __) {
            if (viewModel.isLoading) return const LoadingPlaceholder();

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 24),
                Text(
                  l10n.balanceAvailableLabel,
                  textAlign: TextAlign.center,
                  style: ApplicationTypography.poppinsRegular(12, ApplicationColors.darkGrey),
                ),
                Text(
                  viewModel.totalLiquid,
                  textAlign: TextAlign.center,
                  style: ApplicationTypography.poppinsMedium(28, ApplicationColors.greyHight),
                ),
                const SizedBox(height: 16),
                const DotsSeparator(height: 1),
                const SizedBox(height: 16),
                ExpansionTileView(
                  title: l10n.billsToPayLabel,
                  amount: viewModel.totalExpenses,
                  viewModel: viewModel.expansionExpensesViewModel,
                ),
                const Divider(thickness: 1),
                ExpansionTileView(
                  title: l10n.billsToReceiveLabel,
                  amount: viewModel.totalRevenue,
                  viewModel: viewModel.expansionRevenueViewModel,
                ),
                const Divider(thickness: 1),
                const SizedBox(height: 20),
                ListTile(
                  title: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        l10n.monthClosureTotalPayableLabel,
                        style: ApplicationTypography.poppinsRegular(14, ApplicationColors.grey),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        l10n.monthClosureTotalReceivableLabel,
                        style: ApplicationTypography.poppinsRegular(12, ApplicationColors.lightGrey02),
                      ),
                    ],
                  ),
                  trailing: Column(
                    children: [
                      Text(
                        viewModel.totalExpenses,
                        style: ApplicationTypography.poppinsRegular(14, ApplicationColors.grey),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        viewModel.totalRevenue,
                        style: ApplicationTypography.poppinsRegular(12, ApplicationColors.lightGrey02),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 50),
              ],
            );
          },
        ),
      ),
      floatingActionButton: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          if (viewModel.isLoading) return const SizedBox.shrink();

          return InkWell(
            onTap: viewModel.didTapPayNow,
            child: Container(
              height: 50,
              width: double.maxFinite,
              decoration: BoxDecoration(
                color: ApplicationColors.greenMainButton01,
                borderRadius: BorderRadius.circular(32),
              ),
              child: Center(
                child: _labelButton,
              ),
            ),
          );
        },
      ),
    );
  }
}
