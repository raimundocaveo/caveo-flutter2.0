import 'package:flutter/material.dart';
import 'package:flutter_svg_icons/flutter_svg_icons.dart';
import 'package:provider/provider.dart';

import '../../../shared/components/rounded_button.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';

abstract class PayTaxesConfirmationViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  Future<void> reloadData();
  void onTapNext();
}

class PayTaxesConfirmationView extends StatelessWidget {
  final PayTaxesConfirmationViewModelProtocol viewModel;

  const PayTaxesConfirmationView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: viewModel,
      child: DefaultNewScaffold(
        title: 'Pagamentos Concluídos',
        body: RefreshIndicator(
          onRefresh: () => viewModel.reloadData(),
          child: LayoutBuilder(
            builder: (_, constraints) {
              return AnimatedBuilder(
                animation: viewModel,
                builder: (_, __) {
                  if (viewModel.isLoading) return const LoadingPlaceholder();

                  return Consumer<PayTaxesConfirmationViewModelProtocol>(
                    builder: (context, viewModel, _) {
                      return Stack(
                        children: [
                          ListView(
                            padding:
                                const EdgeInsets.only(bottom: 80.0, top: 22.0),
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 22.0),
                                child: Text(
                                  'Parabéns, todos seus impostos foram pagos com sucesso 🎉',
                                  style: AppFonts.golosTextMedium(
                                      18, AppColors.baseGrey),
                                ),
                              ),
                              const SizedBox(height: 20.0),
                              Container(
                                padding: const EdgeInsets.all(16.0),
                                margin: const EdgeInsets.symmetric(
                                    horizontal: 22.0, vertical: 8.0),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(8.0),
                                  border: Border.all(
                                      color: AppColors.baseGrayWithOpactity),
                                ),
                                child: Row(
                                  children: [
                                    const SvgIcon(
                                      icon:
                                          SvgIconData(Constants.icMoneyBagPath),
                                      size: 40.0,
                                      color: AppColors.baseGrayWithOpactity,
                                    ),
                                    const SizedBox(width: 16.0),
                                    Expanded(
                                      child: RichText(
                                        text: TextSpan(
                                          style: AppFonts.golosTextRegular(
                                              14, AppColors.baseGrey),
                                          children: [
                                            const TextSpan(
                                              text: 'Você pagou um total de ',
                                            ),
                                            TextSpan(
                                              text: 'R\$2.500,00',
                                              style: AppFonts.golosTextMedium(
                                                  14, AppColors.greyHight),
                                            ),
                                            const TextSpan(
                                              text: ' em impostos neste mês!',
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8.0),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 20.0),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 22.0),
                                child: RichText(
                                  text: TextSpan(
                                    style: AppFonts.golosTextRegular(
                                        12, AppColors.baseGrey),
                                    children: [
                                      const TextSpan(
                                        text: 'Ainda faltam ',
                                      ),
                                      TextSpan(
                                        text: 'R\$2.500,00',
                                        style: AppFonts.golosTextMedium(
                                            12, AppColors.greyHight),
                                      ),
                                      const TextSpan(
                                        text: ' para receber até dia 20/07.',
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(height: 20.0),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 22.0),
                                child: Text(
                                  'Vamos te avisar quando novos pagamento estiverem disponíveis 😀',
                                  style: AppFonts.golosTextMedium(
                                      18, AppColors.baseGrey),
                                ),
                              ),
                            ],
                          ),
                          Positioned(
                            bottom: 32.0,
                            left: 16.0,
                            right: 16.0,
                            child: RoundedButton(
                              onPressed: viewModel.onTapNext,
                              label: 'Ok!',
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
}
