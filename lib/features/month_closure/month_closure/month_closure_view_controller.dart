import 'package:flutter/material.dart';

import '../../../support/components/finished.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../../taxes/taxes_factory.dart';
import '../month_closure_factory.dart';
import 'month_closure_view.dart';

abstract class MonthClosureProtocol extends MonthClosureViewModelProtocol {
  void Function(String enterpriseId)? onTapPayNow;
  void Function(String error)? onFailurePayTaxes;
  void Function(String message)? onSuccessPayTaxes;

  void getMonthClosure();
}

class MonthClosureViewController<ViewModel extends MonthClosureProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const MonthClosureViewController({super.key, required this.viewModel});

  @override
  State<MonthClosureViewController> createState() => _MonthClosureViewControllerState();
}

class _MonthClosureViewControllerState extends State<MonthClosureViewController> {
  final _l10n = Localize.instance.l10n;

  @override
  void initState() {
    _bind();
    widget.viewModel.getMonthClosure();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MonthClosureView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapPayNow = (enterpriseID) {
      Navigator.pushNamed(
        context,
        TaxesFactory.verificationRoute,
        arguments: enterpriseID,
      );
    };

    widget.viewModel.onFailurePayTaxes = (error) {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => Finished(
              message: error,
              onTapButton: _popUntil,
              title: _l10n.paymentErrorTitle,
              labelButton: _l10n.tryAgainLabel,
              iconPath: Constants.icRedClosePath,
            ),
          ),
        );
      }
    };

    widget.viewModel.onSuccessPayTaxes = (message) {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => Finished(
              message: message,
              labelButton: _l10n.confirmationSmileLabel,
              onTapButton: _popUntil,
              title: _l10n.confirmPayments,
              iconPath: Constants.imgPaymentPath,
            ),
          ),
        );
      }
    };
  }

  void _popUntil() {
    final predicate = ModalRoute.withName(MonthClosureFactory.route);
    Navigator.of(context).popUntil(predicate);
  }
}
