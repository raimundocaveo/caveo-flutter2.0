import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/extensions/navigation_extension.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../../taxes/taxes_factory.dart';
import '../month_closure_factory.dart';
import 'month_closure_view.dart';

abstract class MonthClosureProtocol extends MonthClosureViewModelProtocol {
  void Function(String enterpriseId)? onTapPayNow;
  void Function(String error)? onFailurePayTaxes;
  void Function(String message)? onSuccessPayTaxes;
  void Function(String error)? onFailureGetMonthClosure;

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
    widget.viewModel.onFailureGetMonthClosure = (error) {
      showDefaultBottomSheet(
        context: context, 
        title: _l10n.alertTryAgainLaterTitle,
        iconPath: Constants.icRedClosePath,
        message: error,
        cancelButtonLabel: _l10n.closeLabel,
        onTapCancelButton: context.pop,
      );
    };

    widget.viewModel.onTapPayNow = (enterpriseID) {
      Navigator.pushNamed(
        context,
        TaxesFactory.verificationRoute,
        arguments: enterpriseID,
      ).whenComplete(() {
        widget.viewModel.getMonthClosure();
      });
    };

    widget.viewModel.onFailurePayTaxes = (error) {
      if (mounted) {
        goToFinishedPage(
          message: error,
          title: _l10n.paymentErrorTitle,
          onTapButton: _popUntil,
          iconPath: Constants.icRedClosePath,
          labelButton: _l10n.tryAgainLabel,
        );
      }
    };

    widget.viewModel.onSuccessPayTaxes = (message) {
      if (mounted) {
        goToFinishedPage(
          message: message,
          title: _l10n.confirmPayments,
          onTapButton: _popUntil,
          iconPath: Constants.imgPaymentPath,
          labelButton: _l10n.confirmationSmileLabel,
        );
      }
    };
  }

  void _popUntil() {
    final predicate = ModalRoute.withName(MonthClosureFactory.route);
    Navigator.of(context).popUntil(predicate);
  }
}
