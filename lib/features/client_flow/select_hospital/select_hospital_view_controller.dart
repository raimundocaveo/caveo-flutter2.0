import 'package:flutter/material.dart';

import '../../../models/company_data.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../../register_company/di/register_company_factory.dart';
import '../../register_company/models/register_arguments.dart';
import 'select_hospital_view.dart';

abstract class SelectHospitalProtocol extends SelectHospitalViewModelProtocol {
  void Function()? onTapSkipStep;
  void Function(CompanyData companyData)? onTapClient;
  void Function(String error)? onFailureGetAllHospitals;

  void getAllHospitals();
}

class SelectHospitalViewController extends StatefulWidget {
  final SelectHospitalProtocol viewModel;

  const SelectHospitalViewController({super.key, required this.viewModel});

  @override
  State<SelectHospitalViewController> createState() => _SelectHospitalViewControllerState();
}

class _SelectHospitalViewControllerState extends State<SelectHospitalViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
    widget.viewModel.getAllHospitals();
  }

  @override
  Widget build(BuildContext context) {
    return SelectHospitalView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onFailureGetAllHospitals = (error) {
      final l10n = Localize.instance.l10n;

      showDefaultBottomSheet(
        context: context,
        title: l10n.alertTryAgainLaterTitle,
        iconPath: Constants.icRedClosePath,
        message: error,
        cancelButtonLabel: l10n.closeLabel,
        onTapCancelButton: Navigator.of(context).pop,
      );
    };

    widget.viewModel.onTapClient = (companyData) {
      final registerArguments = RegisterArguments(formPosition: 1, companyData: companyData);

      Navigator.pushNamed(context, RegisterCompanyFactory.route, arguments: registerArguments);
    };

    widget.viewModel.onTapSkipStep = () {
      final registerArguments = RegisterArguments(formPosition: 0);

      Navigator.pushNamed(context, RegisterCompanyFactory.route, arguments: registerArguments);
    };
  }
}
