import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import '../../../../support/styles/application_colors.dart';
import '../../../../support/styles/application_typography.dart';
import '../../../../support/styles/decorations/box_decorations.dart';
import '../../../../support/utils/event_trigger.dart';
import '../../../components/rounded_button.dart';
import '../../../components/toast.dart';
import '../../../models/fatura_model.dart';
import '../../../services/fatura_service.dart';
import '../../../utils/date_format_utils.dart';
import '../../faturas/fatura_main.dart';
import 'fatura_cancelamento_action.dart';
import 'fatura_submit_action.dart';
import 'fatura_view.dart';

class FaturaReview extends StatefulWidget {
  final Fatura? fatura;
  bool? enableSubmit;

  FaturaReview({super.key, required this.fatura, this.enableSubmit = true});

  @override
  _FaturaReviewState createState() => _FaturaReviewState();
}

class _FaturaReviewState extends State<FaturaReview> {
  bool duplicateMode = false;

  @override
  void initState() {
    EventTrigger.triggerEvent(event: Event.visualizou_detalhe_nota_fiscal);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecorationApp.baseGradientBackground,
        ),
        title: const Text(
          'Detalhes da Nota Fiscal',
          style: ApplicationTypography.appbarText,
        ),
      ),
      body: Container(
        decoration: BoxDecorationApp.baseGradientBackground,
        child: Stack(
          children: [
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                color: Colors.white,
                height: 300,
              ),
            ),
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.only(top: 10.0),
                child: FaturaView(
                  duplicateMode: duplicateMode,
                  fatura: widget.fatura!,
                ),
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 6.0, offset: Offset(-4, 0))],
          ),
          child: _buildFloatingActionButton(context)),
      //  floatingActionButton: _buildFloatingActionButton(context),
    );
  }

  Widget? _buildFloatingActionButton(BuildContext context) {
    final fatura = widget.fatura;
    final showCancelButton = fatura!.isFaturado || fatura.isSolicitado;
    final buttonVisible = widget.enableSubmit! || showCancelButton;

    if (buttonVisible) {
      return widget.enableSubmit! ? _buildSubmitButton(context, fatura) : _buildCancelButton(context, fatura);
    }

    return null;
  }

  Widget _buildSubmitButton(BuildContext context, Fatura fatura) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: RoundedButton(
          label: 'Faturar',
          onPressed: () {
            showModalBottomSheet(
              context: context,
              backgroundColor: Colors.transparent,
              elevation: 32,
              builder: (_) {
                return FaturaSubmitAction(fatura: fatura);
              },
            ).then((value) {
              if (value) {
                _billInvoiceAction();
              }
            });
          },
        ),
      ),
    );
  }

  Widget _buildCancelButton(BuildContext context, Fatura fatura) {
    final isExpired = DateFormatUtils.month(fatura.issueDate!) != DateFormatUtils.month(DateTime.now().toString());

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            const SizedBox(height: 16),
            RoundedButton(
              label: 'Duplicar boleto',
              onPressed: () {
                //EventTrigger.triggerEvent(event: Event.tentou_cancelar_nota_fiscal);
                widget.enableSubmit = true;
                duplicateMode = true;
                setState(() {});
              },
              leftIcon: const Icon(FontAwesomeIcons.clone),
              flat: true,
              flatTextColor: ApplicationColors.baseBlue01,
              flatBorderColor: ApplicationColors.baseBlue01,
            ),
            const SizedBox(height: 12),
            RoundedButton(
              label: fatura.isSolicitado ? 'Cancelar Solicitação' : 'Cancelar Nota Fiscal',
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
              flat: true,
              flatTextColor: Colors.white,
              flatColor: _colorRoundedButtonHelper(isExpired),
              flatBorderColor: _colorRoundedButtonHelper(isExpired),
            ),
            const SizedBox(height: 12),
          ],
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

      await service.solicitarCancelamento(fatura!);
    } on Error {
      ScaffoldMessenger.of(context).showSnackBar(ToastAlerts().alertMessage(message: 'Erro ao solicitar cancelamento'));
    }
  }

  Future<void> _billInvoiceAction() async {
    try {
      final service = Provider.of<FaturaService>(context, listen: false);
      final fatura = widget.fatura;

      final response = await service.create(fatura!);

      if (response.ok) {
        await Navigator.pushAndRemoveUntil(
            context, MaterialPageRoute(builder: (context) => const FaturaMain()), (r) => r.isFirst);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          ToastAlerts().alertMessage(message: 'Erro na criação da fatura'),
        );
      }
    } on Exception catch (_) {
      ScaffoldMessenger.of(context).showSnackBar(
        ToastAlerts().alertMessage(message: 'Erro ao solicitar o faturamento.'),
      );
    }
  }
}
