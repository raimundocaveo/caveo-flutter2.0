import 'package:flutter/material.dart';

import '../../../../shared/components/rounded_button.dart';
import '../../../../support/components/default_new_scaffold.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';

abstract class TransferRequestConfirmationViewModelProtocol
    with ChangeNotifier {
  void onTapNext();
}

class TransferRequestConfirmationView extends StatelessWidget {
  final TransferRequestConfirmationViewModelProtocol viewModel;

  const TransferRequestConfirmationView({super.key, required this.viewModel});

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
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    'Revise os detalhes da sua transferência',
                    style: AppFonts.golosTextRegular(23, AppColors.baseGrey),
                  ),
                ),
                const SizedBox(height: 4),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: RichText(
                    text: TextSpan(
                      text: 'Para sua conta ',
                      style: AppFonts.golosTextRegular(12, AppColors.baseGrey),
                      children: [
                        TextSpan(
                          text: 'Pessoa Física',
                          style:
                              AppFonts.golosTextMedium(12, AppColors.baseGrey),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                _buildText('Valor', 'R\$ 124,00'),
                const Divider(
                  height: 32,
                  thickness: 1,
                  color: AppColors.baseGrayWithOpactity,
                ),
                _buildText('Chave PIX', '123.456.789-10'),
                const Divider(
                  height: 32,
                  thickness: 1,
                  color: AppColors.baseGrayWithOpactity,
                ),
                _buildText('Nome', 'João da Silva'),
                const Divider(
                  height: 32,
                  thickness: 1,
                  color: AppColors.baseGrayWithOpactity,
                ),
                _buildText('Banco', 'Banco 260 - Nu Pagamentos S.A.'),
                const Divider(
                  height: 32,
                  thickness: 1,
                  color: AppColors.baseGrayWithOpactity,
                ),
              ],
            ),
            Column(
              children: [
                const Spacer(),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: RoundedButton(
                      onPressed: viewModel.onTapNext,
                      label: 'Confirmar Transferência',
                    ),
                  ),
                ),
              ],
            ),
          ],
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
