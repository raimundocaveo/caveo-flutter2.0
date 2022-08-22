import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../shared/components/page_container.dart';
import '../../../shared/components/rounded_button.dart';
import '../../../shared/utils/alert_utils.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/event_trigger.dart';
import 'tax_details_view.dart';

abstract class TaxDetailsProtocol extends TaxDetailsViewModelProtocol {
  void Function() onTapPayTax;
  void Function() onTapCopyBillCode;
  void Function() onTapReissueBillTicket;
  void Function() onStartUpdateTaxesStatus;
  void Function() onSuccessUpdateTaxesStatus;
  void Function() onStartReissueTaxBillTicket;
  void Function() onSuccessReissueTaxBillTicket;
  void Function(String error) onFailureUpdateTaxesStatus;
  void Function(String error) onFailureReissueTaxBillTicket;

  void didTapConfirmPayTax();
  void didTapConfirmReissueTaxBillTicket();
}

class TaxDetailsViewController<ViewModel extends TaxDetailsProtocol> extends StatefulWidget {
  final ViewModel viewModel;
  static const String route = '/tax_details';

  const TaxDetailsViewController({Key key, @required this.viewModel}) : super(key: key);

  @override
  State<TaxDetailsViewController> createState() => _TaxDetailsViewControllerState();
}

class _TaxDetailsViewControllerState extends State<TaxDetailsViewController> {
  bool _isLoading = false;

  Widget get _bodyWidget {
    if (_isLoading) return const LoadingPlaceholder();
    return TaxDetailsView(viewModel: widget.viewModel);
  }

  @override
  void initState() {
    _bind();
    EventTrigger.triggerEvent(event: Event.visualizou_detalhe_imposto);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PageContainer(
      child: _bodyWidget,
      pageTitle: 'Dados do boleto',
    );
  }

  void _bind() {
    widget.viewModel.onTapPayTax = () {
      _showPayTaxConfirmationBottomSheet();
    };

    widget.viewModel.onTapCopyBillCode = () {
      AlertUtils.notifySuccess(
        context: context,
        message: 'Código de barras copiado.',
      );
    };

    widget.viewModel.onTapReissueBillTicket = () {
      _showReissueBillTicketConfirmationBottomSheet();
    };

    widget.viewModel.onStartUpdateTaxesStatus = () {
      setState(() => _isLoading = true);
    };

    widget.viewModel.onSuccessUpdateTaxesStatus = () {
      setState(() => _isLoading = false);
      Navigator.pop<bool>(context, true);
    };

    widget.viewModel.onFailureUpdateTaxesStatus = (error) {
      setState(() => _isLoading = false);
      // TODO(Tiburcio): Implement onFailureUpdateTaxesStatus
    };

    widget.viewModel.onStartReissueTaxBillTicket = () {
      setState(() => _isLoading = true);
    };

    widget.viewModel.onSuccessReissueTaxBillTicket = () {
      setState(() => _isLoading = false);
      Navigator.pop<bool>(context, true);
    };

    widget.viewModel.onFailureReissueTaxBillTicket = (error) {
      setState(() => _isLoading = false);
      // TODO(Tiburcio): Implement onFailureUpdateTaxesStatus
    };
  }

  void _showPayTaxConfirmationBottomSheet() {
    showModalBottomSheet(
      context: context,
      enableDrag: false,
      isDismissible: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 24),
              SvgPicture.asset('assets/images/svg/img_payment.svg'),
              const SizedBox(height: 16),
              Text(
                'Confirmar pagamentos',
                textAlign: TextAlign.center,
                style: ApplicationTypography.poppinsMediumDarkGray(16),
              ),
              const SizedBox(height: 16),
              Text(
                'Após marcar um pagamento, você não pode desfazer essa ação. Deseja confirmar?',
                textAlign: TextAlign.center,
                style: ApplicationTypography.poppinsMediumLightGray02(14),
              ),
              const SizedBox(height: 48),
              RoundedButton(
                label: 'Confirmar',
                onPressed: _confirmPayTax,
              ),
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: _cancelPayTax,
                child: const Text('Cancelar'),
                style: OutlinedButton.styleFrom(
                  fixedSize: const Size.fromHeight(50),
                  primary: const Color.fromRGBO(0, 56, 151, 1),
                  backgroundColor: const Color.fromRGBO(233, 238, 246, 1),
                  side: const BorderSide(color: Color.fromRGBO(0, 56, 151, 1)),
                  shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(25))),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        );
      },
    );
  }

  void _cancelPayTax() {
    Navigator.pop(context);
  }

  void _confirmPayTax() {
    Navigator.pop(context);
    widget.viewModel.didTapConfirmPayTax();
  }

  void _showReissueBillTicketConfirmationBottomSheet() {
    showModalBottomSheet(
      context: context,
      enableDrag: false,
      isDismissible: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 24),
              SvgPicture.asset('assets/images/svg/img_late_payment.svg'),
              const SizedBox(height: 16),
              Text(
                'Emitir novo boleto',
                textAlign: TextAlign.center,
                style: ApplicationTypography.poppinsMediumDarkGray(16),
              ),
              const SizedBox(height: 16),
              Text(
                'Você recebera o novo boleto em até 3 dias úteis, com uma multa no valor de 1% por dia de atraso.',
                textAlign: TextAlign.center,
                style: ApplicationTypography.poppinsMediumLightGray02(14),
              ),
              const SizedBox(height: 48),
              RoundedButton(
                label: 'Confirmar',
                onPressed: _confirmReissueBillTicket,
              ),
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: _cancelReissueBillTicker,
                child: const Text('Cancelar'),
                style: OutlinedButton.styleFrom(
                  fixedSize: const Size.fromHeight(50),
                  primary: const Color.fromRGBO(0, 56, 151, 1),
                  textStyle: ApplicationTypography.segoeSemiBold(17),
                  backgroundColor: const Color.fromRGBO(233, 238, 246, 1),
                  side: const BorderSide(color: Color.fromRGBO(0, 56, 151, 1)),
                  shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(25))),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        );
      },
    );
  }

  void _cancelReissueBillTicker() {
    Navigator.pop(context);
  }

  void _confirmReissueBillTicket() {
    Navigator.pop(context);
    widget.viewModel.didTapConfirmReissueTaxBillTicket();
  }
}
