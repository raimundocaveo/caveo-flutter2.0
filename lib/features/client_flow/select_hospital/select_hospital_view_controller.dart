import 'package:flutter/src/widgets/framework.dart';

import 'select_hospital_view.dart';

abstract class SelectHospitalProtocol extends SelectHospitalViewModelProtocol {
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

  void _bind() {}
}
