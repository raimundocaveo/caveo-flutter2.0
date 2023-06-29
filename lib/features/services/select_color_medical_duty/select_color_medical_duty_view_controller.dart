import 'package:flutter/material.dart';

import '../../../shared/models/servico_model.dart';
import '../../../shared/screens/forms/servico/servico_review.dart';
import 'select_color_medical_duty_view.dart';

abstract class SelectColorMedicalDutyProtocol extends SelectColorMedicalDutyViewModelProtocol {
  void Function(Servico service)? onTapServiceSummary;
}

class SelectColorMedicalDutyViewController<ViewModel extends SelectColorMedicalDutyProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const SelectColorMedicalDutyViewController({super.key, required this.viewModel});

  @override
  State<StatefulWidget> createState() => _SelectColorMedicalDutyViewControllerState();
}

class _SelectColorMedicalDutyViewControllerState extends State<SelectColorMedicalDutyViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return SelectColorMedicalDutyView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapServiceSummary = (Servico service) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ServicoReview(
            servico: service,
            enableSubmit: true,
          ),
        ),
      );
    };
  }
}
