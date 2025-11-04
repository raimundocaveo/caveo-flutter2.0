import 'package:flutter/widgets.dart';

import '../../../shared/caveo_app.dart';
import '../../../shared/services/survicate/survicate_service.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/constants.dart';
import '../banking_factory.dart';
import 'pay_taxes_view.dart';

abstract class PayTaxesProtocol extends PayTaxesViewModelProtocol {
  void Function()? onTapContinue;
  void Function()? onPaymentsSuccessful;
  void Function()? onPartialPaymentSuccessful;
  void Function()? onPaymentError;
  void Function()? onBalanceError;

  void loadContent();
}

class PayTaxesViewController<ViewModel extends PayTaxesProtocol>
    extends StatefulWidget {
  final ViewModel viewModel;

  const PayTaxesViewController({super.key, required this.viewModel});

  @override
  State<PayTaxesViewController> createState() => _PayTaxesViewControllerState();
}

class _PayTaxesViewControllerState extends State<PayTaxesViewController>
    with WidgetsBindingObserver, RouteAware {
  @override
  void initState() {
    super.initState();
    
    // Registra a tela no Survicate
    SurvicateService.enterScreen('PayTaxesScreen');
    
    WidgetsBinding.instance.addObserver(this);
    _bind();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    routeObserver.unsubscribe(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      widget.viewModel.loadContent();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context)!);
  }

  @override
  void didPopNext() {
    widget.viewModel.loadContent();
  }

  @override
  Widget build(BuildContext context) {
    return PayTaxesView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapContinue = () {
      Navigator.pushNamed(
        context, 
        BankingFactory.payTaxesConfirmationRoute,
        arguments: {
          'IsMultiple': true,
        },
      );
    };

    widget.viewModel.onPaymentsSuccessful = () {
      showDefaultBottomSheet(
        context: context,
        title: 'Pagamentos efetuados com sucessos',
        iconPath: Constants.icSuccessInvoicingPath,
        message: 'Os pagamentos foram efetuados com sucesso.',
        cancelButtonLabel: 'Fechar',
        isDismissible: false, // Impede fechar clicando fora ou arrastando
        onTapCancelButton: () {
          Navigator.of(context).pop();
          
          // Dispara evento do Survicate após fechar o modal de sucesso
          WidgetsBinding.instance.addPostFrameCallback((_) {
            SurvicateService.invokeEvent(
              'csatVisualizarModalPagamento1oTributoSaldoConta',
            );
          });
        },
      );
    };

    widget.viewModel.onPartialPaymentSuccessful = () {
      showDefaultBottomSheet(
        context: context,
        title: 'Pagamento parcial realizado',
        iconPath: Constants.icSuccessInvoicingPath,
        message: 'Alguns pagamentos foram efetuados com sucesso. Verifique os restantes.',
        cancelButtonLabel: 'Fechar',
        onTapCancelButton: Navigator.of(context).pop,
      );
    };

    widget.viewModel.onPaymentError = () {
      showDefaultBottomSheet(
        context: context,
        title: 'Erro ao realizar os pagamentos',
        iconPath: Constants.icRedClosePath,
        message: 'Ocorreu um erro ao realizar os pagamentos. Por favor, tente novamente.',
        cancelButtonLabel: 'Fechar',
        onTapCancelButton: Navigator.of(context).pop,
        height: 350,
      );
    };

    widget.viewModel.onBalanceError = () {
      showDefaultBottomSheet(
        context: context,
        title: 'Erro ao realizar os pagamentos',
        iconPath: Constants.icRedClosePath,
        message: 'Saldo insuficiente para a transferência.',
        cancelButtonLabel: 'Fechar',
        onTapCancelButton: Navigator.of(context).pop,
        height: 350,
      );
    };

    widget.viewModel.loadContent();
  }
}
