import 'package:flutter/material.dart';

import '../../../shared/components/dots_separator.dart';
import '../../../shared/components/rounded_button.dart';
import '../../../support/components/default_scaffold.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/localize.dart';
import '../component/expansion_tile/expansion_tile_view.dart';

abstract class MonthClosureViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  bool get isDisableButton;
  String get totalLiquid;
  String get labelButton;
  String get totalRevenue;
  String get totalExpenses;
  ExpansionTileViewModelProtocol get expansionExpensesViewModel;
  ExpansionTileViewModelProtocol get expansionRevenueViewModel;

  void didTapPayNow();
  void didSelectOptions(int mode);
}

class MonthClosureView<ViewModel extends MonthClosureViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const MonthClosureView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultScaffold(
      title: l10n.reviewPaymentTitle,
      body: AnimatedBuilder(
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
                style: ApplicationTypography.poppinsSemiBold(18, ApplicationColors.darkGray),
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
                onTap: viewModel.didSelectOptions,
                title: l10n.payNowLabel,
                amount: viewModel.totalExpenses,
                viewModel: viewModel.expansionExpensesViewModel,
              ),
              const Divider(thickness: 1),
              Visibility(
                child: ExpansionTileView(
                  onTap: viewModel.didSelectOptions,
                  title: l10n.receiveNowLabel,
                  amount: viewModel.totalRevenue,
                  viewModel: viewModel.expansionRevenueViewModel,
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          if (viewModel.isLoading) return const SizedBox.shrink();

          return RoundedButton(
            disabled: viewModel.isDisableButton,
            label: viewModel.labelButton,
            onPressed: viewModel.didTapPayNow,
          );
        },
      ),
    );
  }
}
