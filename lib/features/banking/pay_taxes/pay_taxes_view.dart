import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../design-system/ui/button.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';

abstract class PayTaxesViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  bool get isConfirmingPayment;
  String get totalPayment;
  String get totalBalanceAfterPayment;
  List<Map<String, String>> get taxTotals;
  Future<void> reloadData();
  Future<void> confirmPayment();
}

class PayTaxesView extends StatelessWidget {
  final PayTaxesViewModelProtocol viewModel;

  const PayTaxesView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: viewModel,
      child: DefaultNewScaffold(
        title: 'Revisar Pagamentos',
        body: RefreshIndicator(
          onRefresh: () => viewModel.reloadData(),
          child: LayoutBuilder(
            builder: (_, constraints) {
              return AnimatedBuilder(
                animation: viewModel,
                builder: (_, _) {
                  if (viewModel.isLoading) return const LoadingPlaceholder();

                  return Consumer<PayTaxesViewModelProtocol>(
                    builder: (context, viewModel, _) {
                      return Stack(
                        children: [
                          ListView(
                            padding: const EdgeInsets.only(bottom: 80.0),
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(22.0),
                                child: Text(
                                  'Resumo dos pagamentos',
                                  style: AppFonts.golosTextRegular(
                                    24,
                                    AppColors.baseGrey,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16.0),
                              _buildPaymentRow(
                                'Valor dos Pagamentos',
                                viewModel.totalPayment,
                              ),
                              ...viewModel.taxTotals.map(
                                (tax) => _buildPaymentRow(
                                  tax['label'] ?? '',
                                  tax['value'] ?? '',
                                ),
                              ),
                              _buildPaymentRow(
                                'Saldo Após o Pagamento',
                                viewModel.totalBalanceAfterPayment,
                              ),
                              const SizedBox(height: 28.0),
                            ],
                          ),
                          Positioned(
                            bottom: 32.0,
                            left: 16.0,
                            right: 16.0,
                            child: ButtonWidget(
                              onPressed: viewModel.confirmPayment,
                              text: 'Confirmar Pagamentos',
                              isDisabled: viewModel.isConfirmingPayment,
                              isLoading: viewModel.isConfirmingPayment,
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentRow(String title, String amount) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22.0),
            child: Text(
              title,
              style: AppFonts.golosTextRegular(12, AppColors.baseGrayTitle02),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 22.0,
            ).copyWith(bottom: 8.0),
            child: Text(
              amount,
              style: AppFonts.golosTextMedium(13, AppColors.baseGreySubtitle02),
            ),
          ),
          const Divider(
            color: AppColors.baseGrayWithOpactity,
            thickness: 0.3,
            indent: 0,
            endIndent: 0,
          ),
        ],
      ),
    );
  }
}
