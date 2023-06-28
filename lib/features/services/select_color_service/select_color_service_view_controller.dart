import 'package:flutter/material.dart';

import '../../../shared/models/servico_model.dart';
import '../../../shared/screens/forms/servico/servico_review.dart';
import 'select_color_service_view.dart';

abstract class SelectColorServiceProtocol extends SelectColorServiceViewModelProtocol {
  void Function(Servico service)? onTapServiceSummary;
}

class SelectColorServiceViewController<ViewModel extends SelectColorServiceProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const SelectColorServiceViewController({super.key, required this.viewModel});

  @override
  State<StatefulWidget> createState() => _SelectColorServiceViewControllerState();
}

class _SelectColorServiceViewControllerState extends State<SelectColorServiceViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return SelectColorServiceView(viewModel: widget.viewModel);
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
