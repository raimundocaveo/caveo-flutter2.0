import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import '../../../../features/invoice/invoice_factory.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/styles/application_colors.dart';
import '../../../../support/styles/decorations/box_decorations.dart';
import '../../../../support/utils/event_trigger.dart';
import '../../../../support/utils/localize.dart';
import '../../../components/rounded_button.dart';
import '../../../components/toast.dart';
import '../../../models/fatura_model.dart';
import '../../../services/fatura_service.dart';
import '../../../utils/date_format_utils.dart';
import 'fatura_cancelamento_action.dart';
import 'fatura_submit_action.dart';
import 'fatura_view.dart';

class FaturaReview extends StatefulWidget {
  final Fatura fatura;
  bool enableSubmit;

  FaturaReview({super.key, required this.fatura, this.enableSubmit = true});

  @override
  _FaturaReviewState createState() => _FaturaReviewState();
}

class _FaturaReviewState extends State<FaturaReview> {
  final l10n = Localize.instance.l10n;
  bool duplicateMode = false;

  @override
  void initState() {
    EventTrigger.triggerEvent(event: Event.visualizou_detalhe_nota_fiscal);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: BoxDecorationApp.baseGradientBackground,
        ),
        title: Text(
          l10n.invoiceDetailsTitle,
          style: AppFonts.golosTextMedium(18, AppColors.white),
        ),
      ),
      body: Container(
        decoration: BoxDecorationApp.baseGradientBackground,
        child: Stack(
          children: [
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                color: ApplicationColors.white,
                height: 300,
              ),
            ),
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.only(top: 10.0),
                child: FaturaView(duplicateMode: duplicateMode, fatura: widget.fatura),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _bottomButtonWidget(),
    );
  }

  Widget? _bottomButtonWidget() {
    final fatura = widget.fatura;
    final showCancelButton = fatura.isFaturado || fatura.isSolicitado;
    final buttonVisible = widget.enableSubmit || showCancelButton;

    if (buttonVisible) {
      if (widget.enableSubmit) return _buildSubmitButton(fatura);

      return _buildCancelButton(fatura);
    }

    return null;
  }

  Widget _buildSubmitButton(Fatura fatura) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: RoundedButton(
          label: l10n.invoiceButtonLabel,
          onPressed: () {
            showModalBottomSheet(
              context: context,
              elevation: 32,
              backgroundColor: Colors.transparent,
              builder: (_) => FaturaSubmitAction(fatura: fatura),
            ).then((value) {
              if (value) _billInvoiceAction();
            });
          },
        ),
      ),
    );
  }

  Widget _buildCancelButton(Fatura fatura) {
    final isExpired = DateFormatUtils.month(fatura.issueDate!) != DateFormatUtils.month(DateTime.now().toString());

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 6.0, offset: Offset(-4, 0))],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              const SizedBox(height: 16),
              RoundedButton(
                label: l10n.duplicateInvoiceLabel,
                flat: true,
                leftIcon: const Icon(FontAwesomeIcons.clone, size: 16),
                flatTextColor: ApplicationColors.baseBlue01,
                flatBorderColor: ApplicationColors.baseBlue01,
                onPressed: () {
                  EventTrigger.triggerEvent(event: Event.tentou_duplicar_fatura);
                  fatura.id = null;
                  fatura.expectedDate = DateTime.now().toIso8601String();
                  fatura.issueDate = DateTime.now().toIso8601String();
                  widget.enableSubmit = true;
                  widget.fatura.servicos = [];
                  widget.fatura.createdAt = null;
                  widget.fatura.updatedAt = null;
                  duplicateMode = true;
                  setState(() {});
                },
              ),
              const SizedBox(height: 12),
              RoundedButton(
                label: fatura.isSolicitado ? l10n.cancelRequestLabel : l10n.cancelInvoiceLabel,
                flat: true,
                flatTextColor: Colors.white,
                flatColor: _colorRoundedButtonHelper(isExpired),
                flatBorderColor: _colorRoundedButtonHelper(isExpired),
                onPressed: () {
                  EventTrigger.triggerEvent(event: Event.tentou_cancelar_nota_fiscal);
                  if (!fatura.isCancelado) {
                    showModalBottomSheet(
                      backgroundColor: Colors.transparent,
                      context: context,
                      elevation: 32,
                      builder: (_) {
                        return FaturaCancelamentoAction(fatura: fatura, isExpired: isExpired);
                      },
                    ).then((value) {
                      if (value) {
                        _cancelInvoiceAction().whenComplete(
                          () => Navigator.pop(context),
                        );
                      }
                    });
                  }
                },
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  Color _colorRoundedButtonHelper(bool isExpired) {
    return isExpired ? ApplicationColors.disabledCancelButtonColor : ApplicationColors.activeCancelButtonColor;
  }

  Future<void> _cancelInvoiceAction() async {
    try {
      final service = Provider.of<FaturaService>(context, listen: false);
      final fatura = widget.fatura;

      await service.solicitarCancelamento(fatura);
    } on Error {
      ScaffoldMessenger.of(context).showSnackBar(ToastAlerts().alertMessage(message: l10n.alertTryAgainLaterTitle));
    }
  }

  Future<void> _billInvoiceAction() async {
    try {
      final service = Provider.of<FaturaService>(context, listen: false);
      final fatura = widget.fatura;

      final response = await service.create(fatura);

      if (response.ok) {
        if (duplicateMode) await EventTrigger.triggerEvent(event: Event.duplicou_fatura);

        await Navigator.pushNamedAndRemoveUntil(context, InvoiceFactory.invoiceListRoute, (r) => r.isFirst);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          ToastAlerts().alertMessage(message: l10n.invoiceErrorCreationMessage),
        );
      }
    } on Exception catch (_) {
      ScaffoldMessenger.of(context).showSnackBar(
        ToastAlerts().alertMessage(message: l10n.invoiceErrorSolicitionMessage),
      );
    }
  }
}
