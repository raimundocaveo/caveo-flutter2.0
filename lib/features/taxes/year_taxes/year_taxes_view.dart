import 'package:flutter/material.dart';

import '../../../models/month_taxes_simple.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/localize.dart';
import '../components/month_item/month_item_view.dart';

abstract class YearTaxesViewModelProtocol extends ChangeNotifier {
  String get year;
  bool get isLoading;
  List<MonthItemViewModelProtocol> get monthsViewModels;

  void didTapForward();
  void didTapBackward();
  Future<void> onRefresh();
  void didTapMonth(MonthTaxesSimple month);
}

class YearTaxesView<ViewModel extends YearTaxesViewModelProtocol>
    extends StatelessWidget {
  final ViewModel viewModel;

  const YearTaxesView({super.key, required this.viewModel});

  Widget get _monthListWidget {
    final l10n = Localize.instance.l10n;

    if (viewModel.isLoading) return const LoadingPlaceholder();

    if (viewModel.monthsViewModels.isEmpty) {
      return Column(
        children: [
          const SizedBox(height: 28),
          Text(
            l10n.yearTaxesNoTributesLabel,
            style: AppFonts.golosTextMedium(18, AppColors.darkGrey01),
          ),
          const SizedBox(height: 20),
          Text(
            l10n.tributesEmptyTaxesLabel,
            style: AppFonts.golosTextRegular(14, AppColors.lightGrey04),
            textAlign: TextAlign.center,
          ),
        ],
      );
    }
    return ListView.separated(
      itemBuilder: _monthItemBuilder,
      itemCount: viewModel.monthsViewModels.length,
      separatorBuilder: (_, _) => const Divider(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultNewScaffold(
      title: l10n.taxes,
      body: RefreshIndicator(
        onRefresh: viewModel.onRefresh,
        child: Stack(
          children: [
            ListView(physics: const AlwaysScrollableScrollPhysics()),
            AnimatedBuilder(
              animation: viewModel,
              builder: (_, _) {
                return Column(
                  children: [
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: viewModel.didTapBackward,
                          icon: const Icon(Icons.keyboard_arrow_left_rounded),
                        ),
                        Text(
                          viewModel.year,
                          style: AppFonts.golosTextRegular(
                            20,
                            AppColors.darkGrey,
                          ),
                        ),
                        IconButton(
                          onPressed: viewModel.didTapForward,
                          icon: const Icon(Icons.keyboard_arrow_right_rounded),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Expanded(child: _monthListWidget),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _monthItemBuilder(BuildContext context, int index) {
    final monthViewModel = viewModel.monthsViewModels.elementAt(index);

    return MonthItemView(
      padding: 24,
      viewModel: monthViewModel,
      onPressed: viewModel.didTapMonth,
    );
  }
}
