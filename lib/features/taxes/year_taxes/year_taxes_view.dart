import 'package:flutter/material.dart';

import '../../../models/month_taxes_simple.dart';
import '../../../shared/utils/gradients.dart';
import '../../../support/placeholders/empty_placeholder.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/application_typography.dart';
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

class YearTaxesView<ViewModel extends YearTaxesViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const YearTaxesView({Key key, @required this.viewModel}) : super(key: key);

  Widget get _monthListWidget {
    final l10n = Localize.instance.l10n;

    if (viewModel.isLoading) return const LoadingPlaceholder();

    if (viewModel.monthsViewModels.isEmpty) return EmptyPlaceholder(message: l10n.emptyTaxesListMessage);

    return ListView.separated(
      itemBuilder: _monthItemBuilder,
      itemCount: viewModel.monthsViewModels.length,
      separatorBuilder: (_, __) => const Divider(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Scaffold(
      backgroundColor: const Color.fromRGBO(248, 249, 249, 1),
      appBar: AppBar(
        centerTitle: true,
        title: Text(l10n.taxes),
        flexibleSpace: Container(decoration: CaveoGradients.baseGradient(context)),
      ),
      body: RefreshIndicator(
        onRefresh: viewModel.onRefresh,
        child: Stack(
          children: [
            ListView(
              physics: const AlwaysScrollableScrollPhysics(),
            ),
            AnimatedBuilder(
              animation: viewModel,
              builder: (_, __) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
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
                            style: ApplicationTypography.poppinsRegularDarkGray(20),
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
                  ),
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
      viewModel: monthViewModel,
      onPressed: viewModel.didTapMonth,
    );
  }
}
