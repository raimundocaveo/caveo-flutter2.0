import 'package:flutter/material.dart';

import '../../../models/date_range.dart';
import '../../../models/editable_form_arguments.dart';
import '../../../shared/models/servico_model.dart';
import '../../../support/extensions/dialog_extension.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../di/service_factory.dart';
import 'service_list_view.dart';

abstract class ServiceListProtocol extends ServiceListViewModelProtocol {
  void Function(DateRange dateRange)? onTapService;
  void Function(Servico service)? onTapResumeService;
  void Function(String error)? onFailureGetMonthlyServices;
  void Function()? onTapServiceType;
  void loadContent();
}

class ServiceListViewController<ViewModel extends ServiceListProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const ServiceListViewController({super.key, required this.viewModel});

  @override
  State<StatefulWidget> createState() => _ServiceListViewControllerState();
}

class _ServiceListViewControllerState extends State<ServiceListViewController> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.loadContent();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return ServiceListView(viewModel: widget.viewModel);
  }

  void _bind() {
    final l10n = Localize.instance.l10n;

    widget.viewModel.onFailureGetMonthlyServices = (error) {
      if (mounted) {
        showDefaultBottomSheet(
          height: 440,
          title: l10n.alertTryAgainLaterTitle,
          iconPath: Constants.icRedClosePath,
          message: error,
          cancelButtonLabel: l10n.closeLabel,
          onTapCancelButton: Navigator.of(context).pop,
        );
      }
    };

    widget.viewModel.onTapResumeService = (Servico service) {
      final serviceArguments = EditableFormArgument<Servico>(value: service, isEditable: true);
      Navigator.of(context)
          .pushNamed(
        ServiceFactory.serviceReviewRoute,
        arguments: serviceArguments,
      )
          .then((_) {
        widget.viewModel.loadContent();
      });
    };

    widget.viewModel.onTapService = (DateRange dateRange) {
      Navigator.of(context).pushNamed(ServiceFactory.monthlyServicesRoute, arguments: dateRange).then((_) {
        widget.viewModel.loadContent();
      });
    };

    widget.viewModel.onTapServiceType = () {
      Navigator.pushNamed(context, ServiceFactory.serviceTypeRoute).then((_) {
        widget.viewModel.loadContent();
      });
    };
  }
}
