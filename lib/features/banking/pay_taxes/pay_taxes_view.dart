import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../shared/components/rounded_button.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';

abstract class PayTaxesViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  Future<void> reloadData();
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
                builder: (_, __) {
                  if (viewModel.isLoading) return const LoadingPlaceholder();

                  return Consumer<PayTaxesViewModelProtocol>(
                      builder: (context, viewModel, _) {
                    return ListView(
                      children: [
                        Text(
                          'Resumo dos pagamentos',
                          style:
                              AppFonts.golosTextRegular(24, AppColors.baseGrey),
                        ),
                        const Divider(),
                        const SizedBox(height: 16.0),
                        _buildPaymentRow('Valor dos Pagamentos', 'R\$750,00'),
                        _buildPaymentRow('Pagamento INSS', 'R\$400,00'),
                        _buildPaymentRow('Pagamento DAS', 'R\$350,00'),
                        _buildPaymentRow('Saldo Após o Pagamento', 'R\$XX,XX'),
                        const SizedBox(height: 28.0),
                        Center(
                          child: RoundedButton(
                            onPressed: () {}, // Use the callback function here
                            label: 'Recalcular impostos',
                          ),
                        ),
                        const SizedBox(height: 28.0),
                      ],
                    );
                  });
                },
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentRow(String title, String amount) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppFonts.golosTextRegular(16, AppColors.baseGrey),
        ),
        Text(
          amount,
          style: AppFonts.golosTextMedium(16, AppColors.baseGrey),
        ),
        const Divider(
          color: AppColors.baseGrey, // You can customize the color
          thickness: 0.3, // Adjust thickness if needed
          indent: 0,
          endIndent: 0,
        ),
      ],
    );
  }
}
