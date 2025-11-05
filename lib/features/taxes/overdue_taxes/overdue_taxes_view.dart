import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/components/rounded_button.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/components/default_scroll_view.dart';
import '../../../support/extensions/widget_extension.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../components/overdue_tax_item/overdue_tax_item_view.dart';

abstract class OverdueTaxesViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  String get totalOverdueTaxes;
  bool get isRecalculatingTaxes;
  Future<void> onRefresh();
  void recalculateTaxes();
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
            builder: (_, _) {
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
                      style: AppFonts.golosTextRegular(
                        12,
                        AppColors.lightGrey02,
                      ),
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
                          12,
                          AppColors.lightGrey02,
                        ),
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
                    _buttonTaxAction(context),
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

    // if tax is not vencido, return null
    if (tax.status != 'Vencido') return const SizedBox.shrink();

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

  Widget _taxItemSeparatorBuilder(BuildContext context, int index) {
    return const Divider();
  }

  Widget _buttonTaxAction(BuildContext context) {
    return RoundedButton(
      label: 'Recalcular Boletos',
      onPressed: () => _showConfirmationBottomSheet(context),
      flatBorderColor: AppColors.green,
      flatTextColor: AppColors.white,
      loading: viewModel.isRecalculatingTaxes,
    ).visibility(viewModel.taxes.isNotEmpty);
  }

  void _showConfirmationBottomSheet(BuildContext context) {
    final l10n = Localize.instance.l10n;

    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
          height: 600,
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  icon: const Icon(Icons.close),
                  iconSize: 24,
                  color: AppColors.grey01,
                  onPressed: () => context.pop(),
                ),
              ),
              SizedBox(
                width: 140,
                height: 140,
                child: SvgPicture.asset(Constants.icAttention3dYellow),
              ),
              const SizedBox(height: 22),
              Text(
                l10n.confirmTaxesRecalculationTitle,
                style: AppFonts.golosTextRegular(16, AppColors.black),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 22),
              Text(
                l10n.confirmTaxesRecalculationMessage,
                style: AppFonts.golosTextRegular(14, AppColors.lightGrey02),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              RoundedButton(
                label: l10n.confirmTaxesRecalculationButton,
                onPressed: () {
                  context.pop();
                  viewModel.recalculateTaxes();
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
