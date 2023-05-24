import 'package:flutter/material.dart';

import '../../../shared/screens/forms/cliente/cliente_form.dart';
import '../../../support/extensions/dialog_extension.dart';
import '../../../support/utils/localize.dart';
import 'select_hospital_view.dart';

abstract class SelectHospitalProtocol extends SelectHospitalViewModelProtocol {
  void Function()? onTapSkipStep;
  void Function(String documentNumber)? onTapClient;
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

    widget.viewModel.onTapClient = (documentNumber) {
      Navigator.pushReplacement(context, MaterialPageRoute(
        builder: (context) {
          return ClienteForm(
            isJuridicalPerson: true,
            documentCompany: documentNumber,
          );
        },
      ));
    };

    widget.viewModel.onTapSkipStep = () {
      Navigator.pushReplacement(context, MaterialPageRoute(
        builder: (context) {
          return const ClienteForm(isJuridicalPerson: true);
        },
      ));
    };
  }
}
