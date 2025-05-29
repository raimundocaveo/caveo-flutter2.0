import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../../shared/utils/currency _input_formatter.dart';
import '../../../../support/components/default_new_scaffold.dart';
import '../../../../support/placeholders/loading_placeholder.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';

abstract class TransferRequestAmountViewModelProtocol with ChangeNotifier {
  String get inputValue;
  bool get isButtonDisabled;
  bool get isSubmitting;
  TextEditingController get textController;
  bool get isLoading;
  String get balance;

  void updateInputValue(String value);
  void onPressContinue();
  Future<void> loadContent();
}

class TransferRequestAmountView extends StatelessWidget {
  final TransferRequestAmountViewModelProtocol viewModel;

  const TransferRequestAmountView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: viewModel,
      child: DefaultNewScaffold(
        title: 'Transferências',
        body: RefreshIndicator(
          onRefresh: viewModel.loadContent,
          child: LayoutBuilder(
            builder: (_, constraints) {
              return AnimatedBuilder(
                animation: viewModel,
                builder: (_, __) {
                  if (viewModel.isLoading) return const LoadingPlaceholder();

                  return Consumer<TransferRequestAmountViewModelProtocol>(
                    builder: (context, viewModel, _) {
                      return Stack(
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
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 24),
                                child: Text(
                                  'Saldo disponível de ${viewModel.balance}',
                                  style: const TextStyle(
                                    color: AppColors.baseGrey,
                                    fontSize: 14,
                                    fontFamily: 'GolosText',
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 24),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    TextFormField(
                                      inputFormatters: [
                                        FilteringTextInputFormatter.digitsOnly,
                                        CurrencyInputFormatter(),
                                      ],
                                      controller: viewModel.textController,
                                      onChanged: viewModel.updateInputValue,
                                      style: AppFonts.golosTextRegular(
                                          25, AppColors.baseGrey),
                                      decoration: InputDecoration(
                                        hintText: viewModel.inputValue,
                                        hintStyle: AppFonts.golosTextRegular(
                                            25, AppColors.baseGrey),
                                        border: const OutlineInputBorder(
                                          borderSide: BorderSide.none,
                                        ),
                                        enabledBorder:
                                            const UnderlineInputBorder(
                                          borderSide: BorderSide(
                                              color: AppColors.baseGrey),
                                        ),
                                        focusedBorder:
                                            const UnderlineInputBorder(
                                          borderSide: BorderSide(
                                              color: AppColors.baseGrey),
                                        ),
                                      ),
                                      keyboardType:
                                          const TextInputType.numberWithOptions(
                                              decimal: true),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 24),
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
                                  onPressed: viewModel.isButtonDisabled || viewModel.isSubmitting || viewModel.isLoading
                                      ? null
                                      : viewModel.onPressContinue,
                                  backgroundColor: viewModel.isButtonDisabled || viewModel.isSubmitting || viewModel.isLoading
                                      ? AppColors.baseGrayWithOpactity
                                      : AppColors.green,
                                  child: viewModel.isSubmitting
                                      ? const SizedBox(
                                          width: 24,
                                          height: 24,
                                          child: CircularProgressIndicator(
                                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                            strokeWidth: 2,
                                          ),
                                      )
                                      : const Icon(Icons.arrow_forward, color: Colors.white),

                                ),
                              );
                            },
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
