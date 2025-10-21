import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/button.dart';
import '../../../../support/components/default_new_scaffold.dart';
import '../../../../support/placeholders/loading_placeholder.dart';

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
                builder: (_, _) {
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
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                ),
                                child: Text(
                                  'Revise os detalhes da sua transferência',
                                  style: Tokens.typography.heading01Medium
                                      .copyWith(
                                        color: Tokens.colors.neutralDark.s500,
                                      ),
                                ),
                              ),
                              SizedBox(height: Tokens.spacing.s4),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                ),
                                child: Text(
                                  'Para sua conta pessoa física',
                                  style: Tokens.typography.heading02Regular
                                      .copyWith(
                                        color: Tokens.colors.neutralDark.s500,
                                      ),
                                ),
                              ),
                              const SizedBox(height: 24),
                              _buildText('Banco', viewModel.bankName),
                              Divider(
                                height: 32,
                                thickness: 1,
                                color: Tokens.colors.neutralLight.s600,
                              ),
                              _buildText(
                                'Valor',
                                viewModel.inputValueFormatted,
                              ),
                              Divider(
                                height: 32,
                                thickness: 1,
                                color: Tokens.colors.neutralLight.s600,
                              ),
                              _buildText('Nome', viewModel.ownerName),
                              Divider(
                                height: 32,
                                thickness: 1,
                                color: Tokens.colors.neutralLight.s600,
                              ),
                              _buildText('Chave PIX', viewModel.pixKey),
                              Divider(
                                height: 32,
                                thickness: 1,
                                color: Tokens.colors.neutralLight.s600,
                              ),
                              SizedBox(height: Tokens.spacing.s16),
                              if (viewModel.shouldShowWarning)
                                warningMaxTransfer(),
                            ],
                          ),
                          Column(
                            children: [
                              const Spacer(),
                              SafeArea(
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: Tokens.spacing.s16,
                                    vertical: Tokens.spacing.s16,
                                  ),
                                  child: ButtonWidget(
                                    onPressed: viewModel.onTapNext,
                                    text: 'Confirmar Transferência',
                                    isDisabled: viewModel.isTransferingPix,
                                    isLoading: viewModel.isTransferingPix,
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
            style: Tokens.typography.paragraph01Regular.copyWith(
              color: Tokens.colors.neutralDark.s500,
            ),
          ),
          SizedBox(height: Tokens.spacing.s4),
          Text(
            description,
            style: Tokens.typography.heading02Medium.copyWith(
              color: Tokens.colors.neutralDark.s500,
            ),
          ),
        ],
      ),
    );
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
            style: Tokens.typography.paragraph01Regular.copyWith(
              color: Tokens.colors.neutral.s600,
            ),
          ),
          SizedBox(height: Tokens.spacing.s8),
          Text(
            'Você ultrapassou o valor sugerido para manter na conta. Essa sugestão serve para reservar o saldo necessário para o pagamento de tributos.',
            style: Tokens.typography.paragraph02Regular.copyWith(
              color: Tokens.colors.neutral.s400,
            ),
          ),
        ],
      ),
    ),
  );
}
