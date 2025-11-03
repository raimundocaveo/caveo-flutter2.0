import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

import '../../../design-system/tokens.dart';
import '../../../design-system/ui/button.dart';
import '../../../models/tax.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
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
  bool get isUpdatingTaxStatus;
  bool get isUpdateVisible;
  bool get isAutomaticPaymentOn;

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
  Future<void> confirm2faCode({
    required String code,
    required String paymentKey,
    required String accountId,
    required String billCode,
  });
  Future<bool> updateTaxStatus();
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
        Transform.translate(
          offset: const Offset(0, 3),
          child: Icon(Icons.download, color: Tokens.colors.brand.s600),
        ),
        TextButton(
          onPressed: widget.viewModel.didTapGenerateBill,
          child: Text(
            'Download do boleto',
            style: Tokens.typography.paragraph01Regular.copyWith(
              color: Tokens.colors.brand.s600,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: widget.viewModel,
      child: DefaultNewScaffold(
        title: 'Detalhes do imposto',
        body: RefreshIndicator(
          onRefresh: () => widget.viewModel.loadData(),
          child: LayoutBuilder(
            builder: (_, constraints) {
              return AnimatedBuilder(
                animation: widget.viewModel,
                builder: (_, _) {
                  if (widget.viewModel.isLoading) {
                    return const LoadingPlaceholder();
                  }

                  return Consumer<TaxDetailViewModelProtocol>(
                    builder: (context, viewModel, _) {
                      return Stack(
                        children: [
                          ListView(
                            padding: const EdgeInsets.only(
                              bottom: 80.0,
                              top: 22.0,
                            ),
                            children: [
                              const SelectableInputTile(
                                label: 'Marcar como pago',
                                isSelected: false,
                              ).visibility(viewModel.isUpdateVisible),
                              _renderRow(
                                title: 'Valor',
                                value: viewModel.amount,
                                icon: Constants.icBankMoneyPath,
                              ),
                              _renderRow(
                                title: 'Emissor',
                                value: viewModel.issuer,
                                icon: Constants.icBankOutline,
                              ),
                              _renderRow(
                                title: 'Vencimento',
                                value: viewModel.dueDate,
                                icon: Constants.icCalendarPath,
                              ),
                              _renderStatus(
                                title: 'Pagamento',
                                status: viewModel.status,
                                value: badgeStatus(),
                                icon: Constants.icPaperMoneyPath,
                              ),
                              _renderRow(
                                title: 'Data de Pagamento',
                                value: viewModel.paymentDate,
                                icon: Constants.icCalendarPath,
                              ).visibility(viewModel.isPaymentDateAvailable),
                              Padding(
                                padding: const EdgeInsets.fromLTRB(
                                  20,
                                  20,
                                  20,
                                  8,
                                ),
                                child: _renderAction(),
                              ),
                              _renderBillcodeRow().visibility(
                                viewModel.isBillcodeVisible,
                              ),
                              _billDownload().visibility(
                                viewModel.status != TaxStatus.paid,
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
              SvgViewer(height: 24, assetPath: icon, color: AppColors.grey),
              const SizedBox(width: 12.0),
              Text(
                title,
                style: AppFonts.golosTextRegular(14, AppColors.baseGrayTitle),
              ),
              const Spacer(),
              Text(
                value,
                style: AppFonts.golosTextMedium(
                  14,
                  AppColors.baseGrayDarkerSubtitle,
                ),
              ),
            ],
          ),
        ),
        const Divider(thickness: 1.0, color: AppColors.baseGrayWithOpactity),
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
          padding: const EdgeInsets.all(24.0),
          child: Row(
            children: [
              SvgViewer(height: 24, assetPath: icon, color: AppColors.grey),
              const SizedBox(width: 12.0),
              Text(
                title,
                style: AppFonts.golosTextRegular(14, AppColors.baseGrayTitle),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24.0,
                  vertical: 8.0,
                ),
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
        const Divider(thickness: 1.0, color: AppColors.baseGrayWithOpactity),
      ],
    );
  }

  Widget _renderBillcodeRow() {
    return Padding(
      padding: EdgeInsets.all(Tokens.spacing.s20),
      child: DottedBorder(
        // color: AppColors.blue01,
        // borderType: BorderType.RRect,
        // radius: const Radius.circular(8.0),
        // padding: EdgeInsets.zero,
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.blue01.withAlpha((0.051 * 255).toInt()),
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
    final status = widget.viewModel.status;

    if (status == TaxStatus.pending && widget.viewModel.isAutomaticPaymentOn) {
      return AppColors.blueHight;
    }

    switch (status) {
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
    final status = widget.viewModel.status;

    if (status == TaxStatus.pending && widget.viewModel.isAutomaticPaymentOn) {
      return 'Débito automático';
    }
    switch (status) {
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
        return ButtonWidget(
          onPressed: widget.viewModel.alertRecalculate,
          text: 'Recalcular imposto',
          isDisabled: widget.viewModel.isRecalculatingTaxes,
          isLoading: widget.viewModel.isRecalculatingTaxes,
        );
      case TaxStatus.pending:
        return ButtonWidget(
          onPressed: widget.viewModel.payTax,
          text: 'Pagar com saldo da conta',
          isDisabled: widget.viewModel.isPayingTax,
          isLoading: widget.viewModel.isPayingTax,
        ).visibility(widget.viewModel.userHasActiveBankingAccount);
      default:
        return const SizedBox();
    }
  }
}

class SelectableInputTile extends StatefulWidget {
  final String label;
  final bool isSelected;

  const SelectableInputTile({
    super.key,
    required this.label,
    required this.isSelected,
  });

  @override
  State<SelectableInputTile> createState() => _SelectableInputTileState();
}

class _SelectableInputTileState extends State<SelectableInputTile>
    with TickerProviderStateMixin {
  bool showFinalImage = false;
  bool isAnimating = false;
  bool hasConfirmed = false;

  late final AnimationController _lottieController;

  @override
  void initState() {
    super.initState();
    _lottieController = AnimationController(vsync: this);
  }

  Future<void> _handleTap() async {
    final confirmed = await BottomSheetHelper.showSimpleBottomSheet(
      context: context,
      viewModel: Provider.of<TaxDetailViewModelProtocol>(
        context,
        listen: false,
      ),
    );

    if (!mounted || !confirmed) return;

    await Future.delayed(const Duration(milliseconds: 300));

    if (!mounted) return;

    setState(() {
      isAnimating = true;
      hasConfirmed = true;
    });
  }

  @override
  void dispose() {
    _lottieController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Widget trailing;

    const checkSize = 36.0;

    if (isAnimating) {
      trailing = SizedBox(
        height: checkSize,
        width: checkSize,
        child: Lottie.asset(
          'assets/animations/check.json',
          controller: _lottieController,
          onLoaded: (composition) {
            _lottieController.duration = composition.duration;
            _lottieController.forward().whenComplete(() {
              if (mounted) {
                setState(() {
                  isAnimating = false;
                  _lottieController.stop();
                });
              }
            });
          },
        ),
      );
    } else if (hasConfirmed) {
      trailing = SizedBox(
        height: checkSize,
        width: checkSize,
        child: Lottie.asset(
          'assets/animations/check.json',
          controller: _lottieController,
          repeat: false,
        ),
      );
    } else {
      trailing = SizedBox(
        width: checkSize,
        height: checkSize,
        child: Center(
          child: Container(
            width: checkSize * 0.7,
            height: checkSize * 0.7,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Tokens.colors.neutral.s500),
              color: widget.isSelected
                  ? Tokens.colors.neutral.s500
                  : Colors.transparent,
            ),
          ),
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: Tokens.spacing.s20),
      child: InkWell(
        onTap: _handleTap,
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: Tokens.spacing.s16,
            vertical: Tokens.spacing.s12,
          ),
          decoration: BoxDecoration(
            border: Border.all(
              color: hasConfirmed
                  ? Tokens.colors.success.s500
                  : Tokens.colors.neutral.s500,
            ),
            borderRadius: BorderRadius.circular(16),
            color: Colors.transparent,
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  hasConfirmed ? 'Imposto pago' : widget.label,
                  style: Tokens.typography.paragraph01Regular.copyWith(
                    color: Tokens.colors.neutral.s600,
                  ),
                ),
              ),
              trailing,
            ],
          ),
        ),
      ),
    );
  }
}

class BottomSheetHelper {
  static Future<bool> showSimpleBottomSheet({
    required BuildContext context,
    required TaxDetailViewModelProtocol viewModel,
  }) async {
    return await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) {
        return ChangeNotifierProvider<TaxDetailViewModelProtocol>.value(
          value: viewModel,
          child: const _ConfirmPaymentBottomSheetContent(),
        );
      },
    ).then((value) => value ?? false);
  }
}

class _ConfirmPaymentBottomSheetContent extends StatefulWidget {
  const _ConfirmPaymentBottomSheetContent();

  @override
  State<_ConfirmPaymentBottomSheetContent> createState() =>
      _ConfirmPaymentBottomSheetContentState();
}

class _ConfirmPaymentBottomSheetContentState
    extends State<_ConfirmPaymentBottomSheetContent> {
  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<TaxDetailViewModelProtocol>();

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 40),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: Alignment.topRight,
            child: IconButton(
              icon: const Icon(Icons.close, size: 20),
              onPressed: () => Navigator.of(context).pop(false),
            ),
          ),
          const Text(
            'Você confirma já ter realizado o pagamento desse imposto?',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          const Text(
            'Marque o imposto como pago somente após ter feito o pagamento, evitando conflitos no controle de seus tributos quitados.',
            style: TextStyle(fontSize: 16, color: Color(0xFF6B7280)),
          ),
          const SizedBox(height: 16),
          ButtonWidget(
            text: 'Sim, confirmar pagamento',
            isLoading: viewModel.isUpdatingTaxStatus,
            isDisabled: viewModel.isUpdatingTaxStatus,
            onPressed: () async {
              final wasSuccessful = await viewModel.updateTaxStatus();

              if (!context.mounted) return;

              if (wasSuccessful) {
                Navigator.of(context).pop(true);
              } else {
                Navigator.of(context).pop(false);
                showDefaultBottomSheet(
                  context: context,
                  title: 'Erro ao marcar como pago',
                  iconPath: Constants.icRedClosePath,
                  message:
                      'Ocorreu um erro ao marcar tributo como pago. Por favor, tente novamente.',
                  cancelButtonLabel: 'Fechar',
                  onTapCancelButton: Navigator.of(context).pop,
                  height: 350,
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
