import 'package:flutter/material.dart';

import '../../../support/components/default_new_scaffold.dart';
import '../../../support/components/default_scroll_view.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/localize.dart';
import '../components/overdue_tax_item/overdue_tax_item_view.dart';

abstract class OverdueTaxesViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  String get totalOverdueTaxes;
  Future<void> onRefresh();
  List<OverdueTaxItemViewModelProtocol> get taxes;
  void didTapTax(String id);
}

class OverdueTaxesView extends StatelessWidget {
  final OverdueTaxesViewModelProtocol viewModel;

  const OverdueTaxesView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultNewScaffold(
      title: l10n.taxes,
      toolbarHeight: 120,
      body: RefreshIndicator(
        onRefresh: viewModel.onRefresh,
        child: DefaultScrollView(
          hasScrollBody: true,
          child: AnimatedBuilder(
            animation: viewModel,
            builder: (_, __) {
              if (viewModel.isLoading) return const LoadingPlaceholder();

              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 42,
                ),
                child: Column(
                  children: [
                    Text(
                      l10n.expiredTaxesLabel,
                      style:
                          AppFonts.golosTextRegular(12, AppColors.lightGrey02),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      viewModel.totalOverdueTaxes,
                      style: AppFonts.golosTextRegular(28, AppColors.black),
                    ),
                    const SizedBox(height: 40),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        l10n.expiredTaxesLabel,
                        style: AppFonts.golosTextRegular(
                            12, AppColors.lightGrey02),
                      ),
                    ),
                    Expanded(
                      child: Scrollbar(
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 24),
                              _taxesListWidget,
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _taxItemBuilder(BuildContext context, int index) {
    final tax = viewModel.taxes[index];

    return OverdueTaxItemView(viewModel: tax, onPressed: viewModel.didTapTax);
  }

  Widget get _taxesListWidget {
    return ListView.separated(
      itemCount: viewModel.taxes.length,
      itemBuilder: _taxItemBuilder,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      separatorBuilder: _taxItemSeparatorBuilder,
    );
  }

  Widget _taxItemSeparatorBuilder(context, index) {
    return const Divider();
  }
}
