import 'package:flutter/material.dart';

import '../../../shared/caveo_app.dart';
import '../../../shared/utils/loading_notifier.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../../taxes/year_taxes/year_taxes_view_controller.dart';
import '../banking_factory.dart';
import 'list_taxes_view.dart';

abstract class ListTaxesProtocol extends ListTaxesViewModelProtocol {
  void Function(DateTime month)? onTapMonthSelector;
  void Function(int taxId)? onTapTax;
  void Function()? onPaymentsSuccessful;
  void Function()? onPartialPaymentSuccessful;
  void Function()? onPaymentError;
  void Function()? onGetTaxError;
  void Function()? onRecalculateTaxes;
  void Function()? onFailToRecalculate;

  void Function()? onTapPayTaxes;

  void updateMonth(DateTime month);

  void cancelPolling();

  @override
  LoadingNotifier get loadingNotifier;
}

class ListTaxesViewController<ViewModel extends ListTaxesProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const ListTaxesViewController({super.key, required this.viewModel});

  @override
  State<ListTaxesViewController> createState() => _ListTaxesViewControllerState();
}

class _ListTaxesViewControllerState extends State<ListTaxesViewController> with WidgetsBindingObserver, RouteAware {
  final l10n = Localize.instance.l10n;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _bind();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    routeObserver.unsubscribe(this);
    widget.viewModel.cancelPolling();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // Reload content when the app comes back to the foreground
      widget.viewModel.loadData();
    } else if (state == AppLifecycleState.inactive || state == AppLifecycleState.paused) {
      // Cancel polling when the app goes into the background
      widget.viewModel.cancelPolling();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context)!);
  }

  @override
  void didPopNext() {
    widget.viewModel.loadData();
  }

  @override
  Widget build(BuildContext context) {
    return ListTaxesView(viewModel: widget.viewModel);
  }

  Future<void> _bind() async {
    await widget.viewModel.loadData();

    widget.viewModel.onTapMonthSelector = (DateTime month) async {
      final selectedMonth = await Navigator.pushNamed(context, YearTaxesViewController.route, arguments: month);

      if (selectedMonth == null) {
        return;
      } 
    
      widget.viewModel.updateMonth(selectedMonth as DateTime);
    };
    
    widget.viewModel.onTapTax = (int taxId) {
      Navigator.pushNamed(
        context,
        BankingFactory.taxDetailRoute,
        arguments: {'taxId': taxId.toString()},
      );
    };

     widget.viewModel.onPaymentsSuccessful = () {
      showDefaultBottomSheet(
        context: context,
        title: 'Pagamentos efetuados com sucessos',
        iconPath: Constants.icSuccessInvoicingPath,
        message: 'Os pagamentos foram efetuados com sucesso.',
        cancelButtonLabel: 'Fechar',
        onTapCancelButton: Navigator.of(context).pop,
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

    widget.viewModel.onGetTaxError = () {
      showDefaultBottomSheet(
        context: context,
        title: 'Erro ao buscar o imposto',
        iconPath: Constants.icRedClosePath,
        message: 'Ocorreu um erro ao tentar buscar os imposto. Por favor, tente novamente.',
        cancelButtonLabel: 'Fechar',
        onTapCancelButton: Navigator.of(context).pop,
        height: 350,
      );
    };

    widget.viewModel.onRecalculateTaxes = () {
     showDefaultBottomSheet(
      context: context,
       title: l10n.confirmTaxesRecalculationTitle,
        iconPath: Constants.icWarning,
         message: l10n.confirmTaxesRecalculationMessage,
        cancelButtonLabel: 'Fechar',
        confirmButtonLabel: 'Recalcular',
        onTapConfirmButton: () {
          widget.viewModel.recalculateTaxes();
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

    widget.viewModel.onTapPayTaxes = () {
      Navigator.pushNamed(context, BankingFactory.payTaxesRoute);
    };
  }
}
