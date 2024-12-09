import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../shared/utils/currency _input_formatter.dart';
import '../../../../support/components/default_new_scaffold.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../components/transfer_request_balance_card.dart';

abstract class TransferRequestAmountViewModelProtocol with ChangeNotifier {
  String get inputValue;
  bool get isButtonDisabled;
  TextEditingController get textController;

  void updateInputValue(String value);
  void onPressSuggestedAmount();
}

class TransferRequestAmountView extends StatelessWidget {
  final TransferRequestAmountViewModelProtocol viewModel;

  const TransferRequestAmountView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
      title: 'Transferência',
      body: RefreshIndicator(
        onRefresh: () async {},
        child: Stack(
          children: [
            ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                const SizedBox(height: 26),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    'Qual é o valor da transferência?',
                    style: TextStyle(
                      color: AppColors.baseGrey,
                      fontSize: 24,
                      fontFamily: 'GolosText',
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    'Saldo disponível de R\$ 1.000,00',
                    style: TextStyle(
                      color: AppColors.baseGrey,
                      fontSize: 14,
                      fontFamily: 'GolosText',
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: TextFormField(
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      CurrencyInputFormatter()
                    ],
                    controller: viewModel.textController,
                    onChanged: viewModel.updateInputValue,
                    style: AppFonts.golosTextRegular(25, AppColors.baseGrey),
                    decoration: InputDecoration(
                      hintText: viewModel.inputValue,
                      hintStyle:
                          AppFonts.golosTextRegular(25, AppColors.baseGrey),
                      border: const OutlineInputBorder(
                        borderSide: BorderSide.none,
                      ),
                      enabledBorder: const UnderlineInputBorder(
                        borderSide: BorderSide(color: AppColors.baseGrey),
                      ),
                      focusedBorder: const UnderlineInputBorder(
                        borderSide: BorderSide(color: AppColors.baseGrey),
                      ),
                    ),
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                  ),
                ),
                const SizedBox(height: 24),
                TransferRequestBalanceCard(
                  title: 'Valor Indicado',
                  balance: 'R\$ 4.650,00',
                  description:
                      'O valor indicado é correspondente ao seu saldo atual já descontando os impostos referentes as notas recebidas!',
                  onButtonPressed: viewModel.onPressSuggestedAmount,
                )
              ],
            ),
            AnimatedBuilder(
              animation: viewModel,
              builder: (_, __) {
                return Positioned(
                  bottom: 36,
                  right: 24,
                  child: FloatingActionButton(
                    disabledElevation: 0,
                    elevation: 0,
                    onPressed: viewModel.isButtonDisabled
                        ? null
                        : viewModel.onPressSuggestedAmount,
                    backgroundColor: viewModel.isButtonDisabled
                        ? AppColors.baseGrayWithOpactity
                        : AppColors.green,
                    child: const Icon(Icons.arrow_forward, color: Colors.white),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
