import 'package:flutter/material.dart';

import '../../../models/company_data.dart';
import '../../../support/extensions/dialog_extension.dart';
import '../../../support/utils/localize.dart';
import '../../register_company/di/register_company_factory.dart';
import 'select_hospital_view.dart';

abstract class SelectHospitalProtocol extends SelectHospitalViewModelProtocol {
  void Function()? onTapSkipStep;
  void Function(CompanyData company)? onTapClient;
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

      showDefaultDialog(
        content: error,
        headTitle: l10n.alertTryAgainLaterTitle,
      );
    };

    widget.viewModel.onTapClient = (company) {
      Navigator.pushNamed(context, RegisterCompanyFactory.route, arguments: company);
    };

    widget.viewModel.onTapSkipStep = () {
      Navigator.pushNamed(context, RegisterCompanyFactory.route);
    };
  }
}
