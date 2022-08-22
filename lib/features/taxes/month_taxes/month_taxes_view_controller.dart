import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../models/tax.dart';
import '../../../shared/components/rounded_button.dart';
import '../../../support/styles/application_typography.dart';
import '../taxes_factory.dart';
import 'month_taxes_view.dart';

abstract class MonthTaxesProtocol extends MonthTaxesViewModelProtocol {
  DateTime get month;
  void Function(Tax tax) onTapTax;
  void Function() onTapSaveStatusUpdate;
  void Function(DateTime month) onTapMonthSelector;
  void Function(String error) onFailureGetMonthTaxes;

  void getMonthTaxes();
  void updateTaxesStatus();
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
      Navigator.pushNamed(context, TaxDetailsViewController.route, arguments: tax).then((haveChanged) {
        if (haveChanged) widget.viewModel.getMonthTaxes();
      });
    };

    widget.viewModel.onTapMonthSelector = (month) {
      Navigator.pushNamed(context, YearTaxesViewController.route, arguments: month).then((month) {
        if (month != null) widget.viewModel.updateMonth(month);
      });
    };

    widget.viewModel.onFailureGetMonthTaxes = (error) {
      // TODO(Tiburcio): Implement onFailureGetMonthTaxes
    };

    widget.viewModel.onTapSaveStatusUpdate = () {
      _showStatusUpdateConfirmationBottomSheet();
    };
  }

  void _showStatusUpdateConfirmationBottomSheet() {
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
                onPressed: _confirmStatusUpdate,
              ),
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: _cancelStatusUpdate,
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

  void _cancelStatusUpdate() {
    Navigator.pop(context);
    widget.viewModel.didTapUpdateStatus();
  }

  void _confirmStatusUpdate() {
    Navigator.pop(context);
    widget.viewModel.updateTaxesStatus();
  }
}
