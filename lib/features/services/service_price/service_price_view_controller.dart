import 'package:flutter/material.dart';

import '../../../models/editable_form_arguments.dart';
import '../../../shared/models/servico_model.dart';
import '../di/service_factory.dart';
import 'service_price_view.dart';

abstract class ServicePriceProtocol extends ServicePriceViewModelProtocol {
  void Function(EditableFormArgument<Servico> service)? goToColorSelection;
  void Function(double price)? onTapEditPrice;
}

class ServicePriceViewController extends StatefulWidget {
  final ServicePriceProtocol viewModel;
  const ServicePriceViewController({super.key, required this.viewModel});

  @override
  State<StatefulWidget> createState() {
    return _ServicePriceViewController();
  }
}

class _ServicePriceViewController extends State<ServicePriceViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return ServicePriceView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.goToColorSelection = (service) {
      Navigator.of(context).pushNamed(ServiceFactory.selectColorRoute, arguments: service);
    };

    widget.viewModel.onTapEditPrice = (price) {
      Navigator.of(context).pop(price);
    };
  }
}
