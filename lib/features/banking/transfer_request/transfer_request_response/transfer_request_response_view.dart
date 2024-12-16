import 'package:flutter/material.dart';
import 'package:flutter_svg_icons/flutter_svg_icons.dart';

import '../../../../shared/components/rounded_button.dart';
import '../../../../support/components/default_new_scaffold.dart';
import '../../../../support/extensions/widget_extension.dart';
import '../../../../support/placeholders/loading_placeholder.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/utils/constants.dart';

abstract class TransferRequestResponseViewModelProtocol with ChangeNotifier {
  void onTapNext();
  void onTapViewInvoices();
  Future<void> reloadData();
  bool get isLoading;
  bool get hasPendingInvoices;
  String get formattedTotalValue;
}

class TransferRequestResponseView extends StatelessWidget {
  final TransferRequestResponseViewModelProtocol viewModel;

  const TransferRequestResponseView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
      title: 'Transferência Concluída',
      body: RefreshIndicator(
        onRefresh: viewModel.reloadData,
        child: LayoutBuilder(builder: (_, constraints) {
          return AnimatedBuilder(
              animation: viewModel,
              builder: (_, __) {
                if (viewModel.isLoading) return const LoadingPlaceholder();

                return Stack(
                  children: [
                    ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: [
                        const SizedBox(height: 26),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Text(
                            'Oba! Sua transferência foi concluída com sucesso 💰',
                            style: AppFonts.golosTextRegular(
                                23, AppColors.baseGrey),
                          ),
                        ),
                        const SizedBox(height: 24.0),
                        Container(
                          padding: const EdgeInsets.all(16.0),
                          margin: const EdgeInsets.symmetric(horizontal: 22.0),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8.0),
                            border: Border.all(
                                color: AppColors.baseGrayWithOpactity),
                          ),
                          child: Row(
                            children: [
                              const SvgIcon(
                                icon: SvgIconData(Constants.icMoneyBagPath),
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
                                        text: 'Você transferiu ',
                                      ),
                                      TextSpan(
                                        text: viewModel.formattedTotalValue,
                                        style: AppFonts.golosTextMedium(
                                            14, AppColors.greyHight),
                                      ),
                                      const TextSpan(
                                        text: ' para sua conta Pessoa Física.',
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8.0),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24.0),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24.0),
                          child: Text(
                            'Quer aproveitar e já realizar o pagamento dos impostos disponíveis?',
                            style: AppFonts.golosTextMedium(
                                16, AppColors.baseGrey),
                          ).visibility(viewModel.hasPendingInvoices),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        const Spacer(),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16.0, vertical: 8.0),
                          child: SizedBox(
                            width: double.infinity,
                            child: OutlinedButton(
                              onPressed: viewModel.onTapViewInvoices,
                              style: OutlinedButton.styleFrom(
                                backgroundColor: AppColors.white,
                                side: const BorderSide(color: AppColors.green),
                              ),
                              child: Text(
                                'Ver impostos disponíveis',
                                style: AppFonts.golosTextRegular(
                                    16, AppColors.green),
                              ),
                            ),
                          ),
                        ).visibility(viewModel.hasPendingInvoices),
                        SafeArea(
                          child: Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 16.0),
                            child: RoundedButton(
                              onPressed: viewModel.onTapNext,
                              label: 'Concluir',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              });
        }),
      ),
    );
  }
}
