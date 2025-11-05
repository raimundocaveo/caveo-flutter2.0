import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/models/servico_model.dart';
import '../../../shared/screens/forms/servico/plantao/calendar_view.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import 'service_type_view.dart';

abstract class ServiceTypeProtocol extends ServiceTypeViewModelProtocol {
  void Function(String error)? onFailureGetTypeService;
  void Function(Servico service)? onTapTypeService;

  void loadContent();
}

class ServiceTypeViewController extends StatefulWidget {
  final ServiceTypeProtocol viewModel;

  const ServiceTypeViewController({super.key, required this.viewModel});

  @override
  State<StatefulWidget> createState() => _ServiceTypeViewControllerState();
}

class _ServiceTypeViewControllerState extends State<ServiceTypeViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
    widget.viewModel.loadContent();
  }

  @override
  Widget build(BuildContext context) {
    return ServiceTypeView(viewModel: widget.viewModel);
  }

  void _bind() {
    final l10n = Localize.instance.l10n;

    widget.viewModel.onTapTypeService = (service) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => CalendarView(servico: service)));
    };

    widget.viewModel.onFailureGetTypeService = (error) {
      if (mounted) {
        showDefaultBottomSheet(
                  context: context,                        

          title: l10n.alertAttentionTitle,
          iconPath: Constants.icRedClosePath,
          message: error,
          cancelButtonLabel: l10n.closeLabel,
          onTapCancelButton: context.pop,
        );
      }
    };
  }
}
