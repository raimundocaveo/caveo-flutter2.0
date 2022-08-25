import 'package:flutter/material.dart';

import '../../../models/tax.dart';
import '../../../shared/models/tributo_model.dart';
import '../../../shared/screens/tributos/tributo_review.dart';
import '../taxes_factory.dart';
import 'month_taxes_view.dart';

abstract class MonthTaxesProtocol extends MonthTaxesViewModelProtocol {
  DateTime get month;
  void Function(Tax tax) onTapTax;
  void Function(DateTime month) onTapMonthSelector;
  void Function(String error) onFailureGetMonthTaxes;

  void getMonthTaxes();
  void updateMonth(DateTime month);
}

class MonthTaxesViewController<ViewModel extends MonthTaxesProtocol> extends StatefulWidget {
  final ViewModel viewModel;
  static const String route = '/month_taxes';

  const MonthTaxesViewController({Key key, @required this.viewModel}) : super(key: key);

  @override
  State<MonthTaxesViewController> createState() => _MonthTaxesViewControllerState();
}

class _MonthTaxesViewControllerState extends State<MonthTaxesViewController> {
  @override
  void initState() {
    _bind();
    widget.viewModel.getMonthTaxes();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MonthTaxesView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapTax = (tax) {
      final tribute = Tributo.fromTax(tax);
      Navigator.push(context, MaterialPageRoute(builder: (context) => TributoReview(tributo: tribute)));
    };

    widget.viewModel.onTapMonthSelector = (month) {
      Navigator.pushNamed(context, YearTaxesViewController.route, arguments: month).then((month) {
        if (month != null) widget.viewModel.updateMonth(month);
      });
    };

    widget.viewModel.onFailureGetMonthTaxes = (error) {
      // TODO(Tiburcio): Implement onFailureGetMonthTaxes
    };
  }
}
