import 'package:flutter/widgets.dart';

import '../../../shared/caveo_app.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/constants.dart';
import '../banking_factory.dart';
import 'taxes_details_confirmation_view.dart';

abstract class TaxDetailProtocol extends TaxDetailViewModelProtocol {
  void Function()? onTapContinue;
  void Function()? onTwoFaCompleted;
  void Function(String paymentKey, String accountId)? onTwoFaRequested;
  void Function()? onPaymentCompleted;

  void setLoadingState(bool isLoading);

  Future<void> confirmTwoFaTaxes(String code, String paymentKey, String accountId);
}

class TaxDetailViewController<ViewModel extends TaxDetailProtocol>
    extends StatefulWidget {
  final ViewModel viewModel;

  const TaxDetailViewController({super.key, required this.viewModel});

  @override
  State<TaxDetailViewController> createState() =>
      _TaxDetailViewControllerState();
}

class _TaxDetailViewControllerState extends State<TaxDetailViewController>
    with WidgetsBindingObserver, RouteAware {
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
    super.dispose();
  }

  @override
  Future<void> didChangeAppLifecycleState(AppLifecycleState state) async {
    if (state == AppLifecycleState.resumed) {
      await widget.viewModel.loadContent();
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
    return TaxDetailView(viewModel: widget.viewModel);
  }

  Future<void> _bind() async {
    widget.viewModel.onTapContinue = () {
      Navigator.popUntil(
        context,
        ModalRoute.withName(BankingFactory.listTaxesRoute),
      );
    };

    widget.viewModel.onPaymentCompleted = () {
      // navigate till sucess
      Navigator.pushNamed(
        context,
        BankingFactory.payTaxesConfirmationRoute,
        arguments: {
          'IsMultiple': false,
        },
      );
    };

    widget.viewModel.onTwoFaRequested = (String paymentKey, String accountId) {
      showOTPBottomSheet(
        title: 'Insira o código de verificação\nde 6 dígitos enviado por E-mail',
        inputLength: 6,
        iconPath: Constants.icMessagePath,
        onComplete: (code) async {
          await widget.viewModel.confirmTwoFaTaxes(code, paymentKey, accountId);
          
          if(mounted) {
            Navigator.pop(context);
            widget.viewModel.onTwoFaCompleted?.call();
          }
        },
      );
    };

    widget.viewModel.onTwoFaCompleted = () {
      showDefaultBottomSheet(
        title: 'Pagamento efetuado com sucesso',
        message: 'O pagamento foi efetuado com sucesso',
        iconPath: Constants.icSuccessInvoicingPath,
        confirmButtonLabel: 'Continuar',
        onTapConfirmButton: () => widget.viewModel.onPaymentCompleted?.call(),
        actionSpacingTop: 16,
        actionSpacingBottom: 16,
      );
    };

    widget.viewModel.setLoadingState(true);
    await widget.viewModel.loadContent();
    widget.viewModel.setLoadingState(false);
  }
}
