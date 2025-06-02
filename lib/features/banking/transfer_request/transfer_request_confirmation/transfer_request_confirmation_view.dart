import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../design-system/tokens.dart';
import '../../../../shared/components/rounded_button.dart';
import '../../../../support/components/default_new_scaffold.dart';
import '../../../../support/placeholders/loading_placeholder.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';

abstract class TransferRequestConfirmationViewModelProtocol
    with ChangeNotifier {
  void onTapNext();
  String get inputValueFormatted;
  bool get isLoading;
  String get ownerName;
  String get bankName;
  String get pixKey;
  bool get shouldShowWarning;
  bool get isTransferingPix;
  void setLoadingState(bool isLoading);
  Future<void> loadContent();
}

class TransferRequestConfirmationView extends StatelessWidget {
  final TransferRequestConfirmationViewModelProtocol viewModel;

  const TransferRequestConfirmationView({super.key, required this.viewModel});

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

                  return Consumer<TransferRequestConfirmationViewModelProtocol>(
                    builder: (context, viewModel, _) {
                      return Stack(
                        children: [
                          ListView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            children: [
                              const SizedBox(height: 26),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 24),
                                child: Text(
                                  'Revise os detalhes da sua transferência',
                                  style: AppFonts.golosTextRegular(
                                      23, AppColors.baseGrey),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 24),
                                child: RichText(
                                  text: TextSpan(
                                    text: 'Para sua conta ',
                                    style: AppFonts.golosTextRegular(
                                        12, AppColors.baseGrey),
                                    children: [
                                      TextSpan(
                                        text: 'Pessoa Física',
                                        style: AppFonts.golosTextMedium(
                                            12, AppColors.baseGrey),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(height: 24),
                              _buildText('Banco', viewModel.bankName),
                              const Divider(
                                height: 32,
                                thickness: 1,
                                color: AppColors.baseGrayWithOpactity,
                              ),
                              _buildText(
                                  'Valor', viewModel.inputValueFormatted),
                              const Divider(
                                height: 32,
                                thickness: 1,
                                color: AppColors.baseGrayWithOpactity,
                              ),
                              _buildText('Nome', viewModel.ownerName),
                              const Divider(
                                height: 32,
                                thickness: 1,
                                color: AppColors.baseGrayWithOpactity,
                              ),
                              _buildText('Chave PIX', viewModel.pixKey),
                              const Divider(
                                height: 32,
                                thickness: 1,
                                color: AppColors.baseGrayWithOpactity,
                              ),
                              SizedBox(
                                height: Tokens.spacing.s16,
                              ),
                              if (viewModel.shouldShowWarning)
                                warningMaxTransfer(),
                            ],
                          ),
                          Column(
                            children: [
                              const Spacer(),
                              SafeArea(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric( 
                                      horizontal: 16.0),
                                  child: RoundedButton(
                                    onPressed: viewModel.onTapNext,
                                    label: 'Confirmar Transferência',
                                    disabled: viewModel.isTransferingPix,
                                    loading: viewModel.isTransferingPix,
                                  ),
                                ),
                              ),
                            ],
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

  Widget _buildText(String title, String description) {
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: AppFonts.golosTextMedium(12, AppColors.baseGrayTitle02),
            ),
            const SizedBox(height: 4),
            Text(
              description,
              style: AppFonts.golosTextMedium(13, AppColors.baseGreySubtitle02),
            ),
          ],
        ));
  }
}

Widget warningMaxTransfer() {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: Tokens.spacing.s24),
    child: Container(
      width: double.infinity,
      padding: EdgeInsets.all(Tokens.spacing.s16),
      decoration: BoxDecoration(
        color: Tokens.colors.warning.s50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Este valor excede a sugestão máxima de transferência.',
            style: Tokens.typography.paragraph01Regular
                .copyWith(color: Tokens.colors.neutral.s600),
          ),
          SizedBox(height: Tokens.spacing.s8),
          Text(
            'Você ultrapassou o valor sugerido para manter na conta. Essa sugestão serve para reservar o saldo necessário para o pagamento de tributos.',
            style: Tokens.typography.paragraph02Regular
                .copyWith(color: Tokens.colors.neutral.s400),
          ),
        ],
      ),
    ),
  );
}
