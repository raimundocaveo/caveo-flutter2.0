import 'package:flutter/material.dart';

import '../../../shared/components/toast.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import 'taxes_details_confirmation_view.dart';

abstract class TaxDetailProtocol extends TaxDetailViewModelProtocol {
  void Function()? onTapCopyToClipboard;
  void Function()? onFailToTapCopyToClipboard;
  void Function()? onFailToLoadData;
  void Function({ required String paymentKey, required String accountId, required String billCode })? onTwoFaRequested;
  void Function()? onPaymentSuccessful;
  void Function()? showBalanceError;
  void Function()? showPaymentError;
  void Function()? onFailToLoadBillFile;
  void Function()? onRecalculateAlert;
  void Function()? onFailToRecalculate;
}

class TaxDetailViewController<ViewModel extends TaxDetailProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const TaxDetailViewController({super.key, required this.viewModel});

  @override
  State<TaxDetailViewController> createState() => _TaxDetailViewControllerState();
}

class _TaxDetailViewControllerState extends State<TaxDetailViewController> {

  final l10n = Localize.instance.l10n;
  
  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TaxDetailView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.loadData();

    widget.viewModel.onTapCopyToClipboard = () {
      ScaffoldMessenger.of(context).showSnackBar(
        ToastAlerts.successMessage(message: 'Código de barras copiado com sucesso!'),
      );
    };

    widget.viewModel.onFailToTapCopyToClipboard = () {
      ScaffoldMessenger.of(context).showSnackBar(
        ToastAlerts.failureMessage(message: 'Falha ao copiar o código de barras!'),
      );
    };

    widget.viewModel.onFailToLoadData = () {
      showDefaultBottomSheet(
        context: context,
        title: 'Erro ao carregar dados',
        iconPath: Constants.icRedClosePath,
        message: 'Ocorreu um erro ao carregar os dados do imposto. Por favor, tente novamente.',
        cancelButtonLabel: 'Fechar',
        onTapCancelButton: Navigator.of(context).pop,
        height: 350,
      );
    };

    widget.viewModel.onFailToLoadBillFile = () {
      showDefaultBottomSheet(
        context: context,
        title: 'Erro ao buscar o boleto',
        iconPath: Constants.icRedClosePath,
        message: 'Ocorreu um erro ao carregar o boleto. Por favor, tente novamente.',
        cancelButtonLabel: 'Fechar',
        onTapCancelButton: Navigator.of(context).pop,
        height: 350,
      );
    };

    widget.viewModel.onPaymentSuccessful = () {
      showDefaultBottomSheet(
        context: context,
        title: 'Pagamento efetuado com sucesso',
        iconPath: Constants.icSuccessInvoicingPath,
        message: 'O pagamento do imposto foi efetuado com sucesso!',
        cancelButtonLabel: 'Fechar',
        onTapCancelButton: Navigator.of(context).pop,
      );
    };

    widget.viewModel.onRecalculateAlert = () {
       showDefaultBottomSheet(
        context: context,
        title: l10n.confirmTaxesRecalculationTitle,
        iconPath: Constants.icWarning,
        message: l10n.confirmTaxesRecalculationMessage,
        cancelButtonLabel: 'Fechar',
        confirmButtonLabel: 'Recalcular',
        onTapConfirmButton: () {
          widget.viewModel.recalculateTax();
          Navigator.of(context).pop();
        },
        onTapCancelButton: Navigator.of(context).pop,
        height: MediaQuery.of(context).size.height * 0.6,
      );
    };

    widget.viewModel.onFailToRecalculate = () {
      showDefaultBottomSheet(
        context: context,
        title: 'Erro ao recalcular imposto',
        iconPath: Constants.icRedClosePath,
        message: 'Ocorreu um erro ao recalcular o imposto. Por favor, tente novamente.',
        cancelButtonLabel: 'Fechar',
        onTapCancelButton: Navigator.of(context).pop,
        height: 350,
      );
    };

    widget.viewModel.onTwoFaRequested = ({ required String paymentKey, required String accountId, required String billCode }) {
      showOTPBottomSheet(
        title: 'Digite o código enviado por email para aprovar sua movimentação',
        inputLength: 6,
        iconPath: Constants.icMessagePath,
        height: 410,
        onComplete: (code) async {
          await widget.viewModel.confirm2faCode(code: code, paymentKey: paymentKey, accountId: accountId, billCode: billCode);

          if(mounted) {
            Navigator.pop(context);
            widget.viewModel.onPaymentSuccessful?.call();       
          }
        },
      );
    };

    widget.viewModel.showBalanceError = () {
      showDefaultBottomSheet(
        context: context,
        title: 'Erro ao realizar transferência',
        iconPath: Constants.icRedClosePath,
        message: 'Saldo insuficiente para a transferência.',
        cancelButtonLabel: 'Fechar',
        onTapCancelButton: Navigator.of(context).pop,
        height: 350,
      );
    };

    widget.viewModel.showPaymentError = () {
      showDefaultBottomSheet(
        context: context,
        title: 'Erro ao realizar pagamento',
        iconPath: Constants.icRedClosePath,
        message: 'Ocorreu um erro ao realizar o pagamento. Por favor, tente novamente.',
        cancelButtonLabel: 'Fechar',
        onTapCancelButton: Navigator.of(context).pop,
        height: 350,
      );
    };
  }
}
