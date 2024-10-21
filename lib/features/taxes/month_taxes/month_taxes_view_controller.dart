import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../../subscription/subscription_view_controller.dart';
import '../overdue_taxes/overdue_taxes_view_controller.dart';
import '../taxes_factory.dart';
import 'month_taxes_view.dart';

abstract class MonthTaxesProtocol extends MonthTaxesViewModelProtocol {
  DateTime get month;
  void Function(String id)? onTapTax;
  void Function()? onTapSaveStatusUpdate;
  void Function(DateTime month)? onTapMonthSelector;
  void Function(String error)? onFailureGetMonthTaxes;
  void Function(String error)? onFailureUpdateTaxesStatus;
  void Function(bool isSubscriptionActive)? verifySubscription;
  void Function()? onTapExpiredTaxes;
  void Function()? onShowRecalculatedTaxesAlert;
  void getMonthTaxes();
  void updateTaxesStatus();
  void updateMonth(DateTime month);
}

class MonthTaxesViewController<ViewModel extends MonthTaxesProtocol> extends StatefulWidget {
  final ViewModel viewModel;
  static const String route = '/month_taxes';

  const MonthTaxesViewController({super.key, required this.viewModel});

  @override
  State<MonthTaxesViewController> createState() => _MonthTaxesViewControllerState();
}

class _MonthTaxesViewControllerState extends State<MonthTaxesViewController> {
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _bind();
    widget.viewModel.getMonthTaxes();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) return const LoadingPlaceholder();

    final arguments = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    final expirationDateString = arguments?['expirationDate'] as String?;

    final fallbackExpiration = DateFormat('dd/MM/yyyy').format(DateTime.now());

    final expirationDate = DateFormat('dd/MM/yyyy').parse(expirationDateString ?? fallbackExpiration);
    
    if(mounted) {
      widget.viewModel.updateMonth(expirationDate);
    }

    return MonthTaxesView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapTax = (id) {
      Navigator.pushNamed(context, TaxDetailsViewController.route, arguments: id).then((haveChanged) {
        widget.viewModel.getMonthTaxes();
      });
    };

    widget.viewModel.onTapMonthSelector = (month) {
      Navigator.pushNamed(context, YearTaxesViewController.route, arguments: month).then((month) {
        if (month != null) widget.viewModel.updateMonth(month as DateTime);
      });
    };

    widget.viewModel.onShowRecalculatedTaxesAlert = () {
      final l10n = Localize.instance.l10n;

      showDefaultBottomSheet(
        title: l10n.alertTaxesRecalculatedTitle,
        iconPath: Constants.icHandCoin,
        message: l10n.alertTaxesRecalculatedMessage,
        confirmButtonLabel: l10n.okLabel,
        onTapConfirmButton: _confirmAlert,
        buttonFontSize: 16,
        titleFontSize: 20,
        actionSpacingTop: 8,
        actionSpacingBottom: 16,
        descriptionFontSize: 12,
      );
    };

    widget.viewModel.onFailureGetMonthTaxes = (error) {
      final l10n = Localize.instance.l10n;

      if (mounted) setState(() => _isLoading = false);

      showDefaultBottomSheet(
        title: l10n.alertTryAgainLaterTitle,
        iconPath: Constants.icRedClosePath,
        message: error,
        cancelButtonLabel: l10n.closeLabel,
        onTapCancelButton: Navigator.of(context).pop,
      );
    };

    widget.viewModel.onFailureUpdateTaxesStatus = (error) {
      final l10n = Localize.instance.l10n;

      if (mounted) setState(() => _isLoading = false);

      showDefaultBottomSheet(
        title: l10n.alertTryAgainLaterTitle,
        iconPath: Constants.icRedClosePath,
        message: error,
        cancelButtonLabel: l10n.closeLabel,
        onTapCancelButton: Navigator.of(context).pop,
      );
    };

    widget.viewModel.onTapSaveStatusUpdate = () {
      final l10n = Localize.instance.l10n;

      showDefaultBottomSheet(
        iconPath: Constants.imgPaymentPath,
        title: l10n.confirmPayments,
        message: l10n.afterMarkingAPaymentYouCannotUndo,
        onTapConfirmButton: _confirmStatusUpdate,
        onTapCancelButton: _cancelStatusUpdate,
      );
    };

    widget.viewModel.verifySubscription = (isSubscriptionActive) {
      final predicate = ModalRoute.withName('/');
      Navigator.pushNamedAndRemoveUntil(context, SubscriptionViewController.route, predicate);
    };

    widget.viewModel.onTapExpiredTaxes  = () {
      Navigator.pushNamed(context, OverdueTaxesViewController.route);
    };
  }

  void _cancelStatusUpdate() {
    Navigator.pop(context);
    widget.viewModel.didTapUpdateStatus();
  }

  void _confirmStatusUpdate() {
    Navigator.pop(context);
    widget.viewModel.updateTaxesStatus();
  }

  void _confirmAlert() {
    Navigator.pop(context);
    widget.viewModel.getMonthTaxes();
  }
}
