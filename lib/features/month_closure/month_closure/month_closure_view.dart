import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../../../shared/components/dots_separator.dart';
import '../../../shared/components/gradient_button.dart';
import '../../../support/components/default_scaffold.dart';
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

    return DefaultScaffold(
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
                  style: ApplicationTypography.poppinsSemiBold(18, ApplicationColors.darkGrey),
                ),
                const SizedBox(height: 8),
                Text(
                  viewModel.totalLiquid,
                  textAlign: TextAlign.center,
                  style: ApplicationTypography.poppinsSemiBold(22, ApplicationColors.baseBlue01),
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
                Visibility(
                  visible: false,
                  child: ExpansionTileView(
                    title: l10n.billsToReceiveLabel,
                    amount: viewModel.totalRevenue,
                    viewModel: viewModel.expansionRevenueViewModel,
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

          return GradientButton(
            startColor: ApplicationColors.baseBlue01,
            endColor: ApplicationColors.baseBlue02,
            borderRadius: BorderRadius.circular(32.0),
            onPressed: viewModel.didTapPayNow,
            child: _labelButton,
          );
        },
      ),
    );
  }
}
