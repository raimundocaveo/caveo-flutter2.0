import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../models/tax.dart';
import '../../../shared/components/rounded_button.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/extensions/widget_extension.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/svg_viewer.dart';

abstract class TaxDetailViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  bool get isRecalculatingTaxes;
  bool get isPayingTax;
  bool get isBillcodeVisible;
  bool get isPaymentDateAvailable;
  bool get userHasActiveBankingAccount;

  String get amount;
  String get issuer;
  String get dueDate;
  String get barcode;
  String get paymentDate;
  TaxStatus get status;

  Future<void> loadData();
  void copyBarcodeToClipboard();
  Future<void> didTapGenerateBill();
  void recalculateTax();
  void alertRecalculate();
  void payTax();
  Future<void> resendCode();
  Future<void> confirm2faCode(
      {required String code,
      required String paymentKey,
      required String accountId,
      required String billCode});
}

class TaxDetailView extends StatefulWidget {
  final TaxDetailViewModelProtocol viewModel;

  const TaxDetailView({super.key, required this.viewModel});

  @override
  State<TaxDetailView> createState() => _TaxDetailViewState();
}

class _TaxDetailViewState extends State<TaxDetailView> {
  Widget _billDownload() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SvgViewer(assetPath: Constants.icDownloadPath),
        TextButton(
          onPressed: widget.viewModel.didTapGenerateBill,
          child: Text(
            'Download do boleto',
            style: AppFonts.golosTextMedium(16, AppColors.green),
          ),
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: widget.viewModel,
      child: DefaultNewScaffold(
        title: 'Detalhes Do Impostos',
        body: RefreshIndicator(
          onRefresh: () => widget.viewModel.loadData(),
          child: LayoutBuilder(
            builder: (_, constraints) {
              return AnimatedBuilder(
                animation: widget.viewModel,
                builder: (_, __) {
                  if (widget.viewModel.isLoading)
                    return const LoadingPlaceholder();

                  return Consumer<TaxDetailViewModelProtocol>(
                    builder: (context, viewModel, _) {
                      return Stack(
                        children: [
                          ListView(
                            padding:
                                const EdgeInsets.only(bottom: 80.0, top: 22.0),
                            children: [
                              _renderRow(
                                  title: 'Valor',
                                  value: viewModel.amount,
                                  icon: Constants.icBankMoneyPath),
                              _renderRow(
                                  title: 'Emissor',
                                  value: viewModel.issuer,
                                  icon: Constants.icBankOutline),
                              _renderRow(
                                  title: 'Vencimento',
                                  value: viewModel.dueDate,
                                  icon: Constants.icCalendarPath),
                              _renderStatus(
                                title: 'Pagamento',
                                status: viewModel.status,
                                value: badgeStatus(),
                                icon: Constants.icPaperMoneyPath,
                              ),
                              _renderRow(
                                      title: 'Data de Pagamento',
                                      value: viewModel.paymentDate,
                                      icon: Constants.icCalendarPath)
                                  .visibility(viewModel.isPaymentDateAvailable),
                              _renderBillcodeRow()
                                  .visibility(viewModel.isBillcodeVisible),
                              _billDownload()
                            ],
                          ),
                          Positioned(
                            bottom: 32.0,
                            left: 16.0,
                            right: 16.0,
                            child: _renderAction(),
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

  Widget _renderRow({
    required String title,
    required String value,
    required String icon,
  }) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(20.0),
          child: Row(
            children: [
              SizedBox(
                width: 40,
                child: SvgViewer(
                  height: 24,
                  assetPath: icon,
                  color: AppColors.grey,
                ),
              ),
              const SizedBox(width: 12.0),
              Text(
                title,
                style: AppFonts.golosTextRegular(14, AppColors.baseGrayTitle),
              ),
              const Spacer(),
              Text(
                value,
                style: AppFonts.golosTextMedium(
                    14, AppColors.baseGrayDarkerSubtitle),
              ),
            ],
          ),
        ),
        const Divider(
          thickness: 1.0,
          color: AppColors.baseGrayWithOpactity,
        ),
      ],
    );
  }

  Widget _renderStatus({
    required String title,
    required TaxStatus status,
    required String value,
    required String icon,
  }) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(20.0),
          child: Row(
            children: [
              SizedBox(
                width: 40,
                child: SvgViewer(
                  height: 24,
                  assetPath: icon,
                  color: AppColors.grey,
                ),
              ),
              const SizedBox(width: 12.0),
              Text(
                title,
                style: AppFonts.golosTextRegular(14, AppColors.baseGrayTitle),
              ),
              const Spacer(),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
                decoration: BoxDecoration(
                  color: _badgeColor().withAlpha(30),
                  borderRadius: const BorderRadius.all(Radius.circular(100.0)),
                ),
                child: Text(
                  value,
                  style: AppFonts.golosTextMedium(14, _badgeColor()),
                ),
              ),
            ],
          ),
        ),
        const Divider(
          thickness: 1.0,
          color: AppColors.baseGrayWithOpactity,
        ),
      ],
    );
  }

  Widget _renderBillcodeRow() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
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
                      widget.viewModel.barcode,
                      style: AppFonts.golosTextMedium(14, AppColors.blue01),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.copy, color: AppColors.blue01),
                onPressed: widget.viewModel.copyBarcodeToClipboard,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _badgeColor() {
    switch (widget.viewModel.status) {
      case TaxStatus.expired:
        return AppColors.red;
      case TaxStatus.pending:
        return AppColors.orange;
      case TaxStatus.waiting:
        return AppColors.blueHight;
      case TaxStatus.paid:
        return AppColors.green;
      default:
        return AppColors.grey;
    }
  }

  String badgeStatus() {
    switch (widget.viewModel.status) {
      case TaxStatus.expired:
        return 'Vencido';
      case TaxStatus.pending:
        return 'Pendente';
      case TaxStatus.waiting:
        return 'Agendado';
      case TaxStatus.paid:
        return 'Pago';
      default:
        return '';
    }
  }

  Widget _renderAction() {
    switch (widget.viewModel.status) {
      case TaxStatus.expired:
        return RoundedButton(
          onPressed: widget.viewModel.alertRecalculate,
          label: 'Recalcular imposto',
          disabled: widget.viewModel.isRecalculatingTaxes,
          loading: widget.viewModel.isRecalculatingTaxes,
        );
      case TaxStatus.pending:
        return RoundedButton(
          onPressed: widget.viewModel.payTax,
          label: 'Pagar com saldo da conta',
          disabled: widget.viewModel.isPayingTax,
          loading: widget.viewModel.isPayingTax,
        ).visibility(widget.viewModel.userHasActiveBankingAccount);
      default:
        return const SizedBox();
    }
  }
}
