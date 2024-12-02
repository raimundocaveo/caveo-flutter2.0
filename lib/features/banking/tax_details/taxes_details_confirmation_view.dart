import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../shared/components/rounded_button.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/svg_viewer.dart';

abstract class TaxDetailViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  String get amount;
  String get issuer;
  String get dueDate;
  String get barcode;

  Future<void> reloadData();
  void onTapNext();
  void copyBarcodeToClipboard();
}

class TaxDetailView extends StatelessWidget {
  final TaxDetailViewModelProtocol viewModel;

  const TaxDetailView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: viewModel,
      child: DefaultNewScaffold(
        title: 'Detalhes Do Impostos',
        body: RefreshIndicator(
          onRefresh: () => viewModel.reloadData(),
          child: LayoutBuilder(
            builder: (_, constraints) {
              return AnimatedBuilder(
                animation: viewModel,
                builder: (_, __) {
                  if (viewModel.isLoading) return const LoadingPlaceholder();

                  return Consumer<TaxDetailViewModelProtocol>(
                    builder: (context, viewModel, _) {
                      return Stack(
                        children: [
                          ListView(
                            padding:
                                const EdgeInsets.only(bottom: 80.0, top: 22.0),
                            children: [
                              _buildDetailRow(
                                icon: Constants.icBankMoneyPath,
                                label: 'Valor',
                                value: viewModel.amount,
                              ),
                              const Divider(
                                height: 32.0,
                                thickness: 1.0,
                                color: AppColors.baseGrayWithOpactity,
                              ),
                              _buildDetailRow(
                                icon: Constants.icBankOutline,
                                label: 'Emissor',
                                value: viewModel.issuer,
                              ),
                              const Divider(
                                height: 32.0,
                                thickness: 1.0,
                                color: AppColors.baseGrayWithOpactity,
                              ),
                              _buildDetailRow(
                                icon: Constants.icCalendarPath,
                                label: 'Vencimento',
                                value: viewModel.dueDate,
                              ),
                              const Divider(
                                height: 32.0,
                                thickness: 1.0,
                                color: AppColors.baseGrayWithOpactity,
                              ),
                              _buildBarcodeRow(viewModel),
                            ],
                          ),
                          Positioned(
                            bottom: 32.0,
                            left: 16.0,
                            right: 16.0,
                            child: RoundedButton(
                              onPressed: viewModel.onTapNext,
                              label: 'Pagar com Saldo da Conta',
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

  Widget _buildDetailRow({
    required String icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        children: [
          SvgViewer(
            height: 24,
            assetPath: icon,
            color: AppColors.grey,
          ),
          const SizedBox(width: 12.0),
          Text(label,
              style: AppFonts.golosTextRegular(14, AppColors.baseGrayTitle)),
          const Spacer(),
          Text(value,
              style: AppFonts.golosTextMedium(
                  14, AppColors.baseGrayDarkerSubtitle)),
        ],
      ),
    );
  }

  Widget _buildBarcodeRow(TaxDetailViewModelProtocol viewModel) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: DottedBorder(
        color: AppColors.blue01,
        borderType: BorderType.RRect,
        radius: const Radius.circular(8.0),
        padding: EdgeInsets.zero,
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.blue01.withOpacity(0.051),
            borderRadius: const BorderRadius.all(Radius.circular(8.0)),
          ),
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      viewModel.barcode,
                      style: AppFonts.golosTextMedium(14, AppColors.blue01),
                    ),
                    const SizedBox(height: 4.0),
                    Text(
                      '*Copie aqui e pague no seu banco.',
                      style: AppFonts.golosTextRegular(10, AppColors.blue01),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.copy, color: AppColors.blue01),
                onPressed: viewModel.copyBarcodeToClipboard,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
