import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../localization/localization.dart';
import '../../../../models/editable_form_arguments.dart';
import '../../../../shared/models/servico_model.dart';
import '../../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../../support/utils/constants.dart';
import '../../di/service_factory.dart';
import 'monthly_services_view.dart';

abstract class MonthlyServicesProtocol extends MonthlyServicesViewModelProtocol {
  void Function(Servico service)? onTapServiceItem;
}

class MonthlyServicesViewController extends StatefulWidget {
  final MonthlyServicesProtocol viewModel;
  const MonthlyServicesViewController({super.key, required this.viewModel});

  @override
  State<StatefulWidget> createState() => _MonthlyServices();
}

class _MonthlyServices extends State<MonthlyServicesViewController> with TickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _bind();
    widget.viewModel.loadContent();
  }

  @override
  Widget build(BuildContext context) {
    _tabController = TabController(length: widget.viewModel.tabs.length, vsync: this);
    return MonthlyServicesView(
      viewModel: widget.viewModel,
      tabController: _tabController,
    );
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
  }

  void _bind() {
    widget.viewModel.onTapNewService = () {
      Navigator.of(context).pushNamed(ServiceFactory.serviceTypeRoute);
    };

    widget.viewModel.onFailure = (Localization l10n, error) {
      if (mounted) {
        showDefaultBottomSheet(
                  context: context,                        

          title: l10n.alertTryAgainLaterTitle,
          iconPath: Constants.icRedClosePath,
          message: error,
          cancelButtonLabel: l10n.closeLabel,
          onTapCancelButton: context.pop,
        );
      }
    };

    widget.viewModel.onTapServiceItem = (Servico service) {
      final serviceArguments = EditableFormArgument<Servico>(value: service, isEditable: true);
      Navigator.of(context).pushNamed(ServiceFactory.serviceReviewRoute, arguments: serviceArguments);
    };
  }
}
