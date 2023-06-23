import 'package:flutter/material.dart';

import '../../../shared/models/servico_model.dart';
import '../../../shared/models/tipo_model.dart';
import '../../../shared/screens/forms/servico/servico_review.dart';
import '../../../shared/screens/servicos/servicos_list.dart';
import '../../../support/extensions/dialog_extension.dart';
import '../../../support/utils/localize.dart';
import '../di/service_factory.dart';
import 'service_lis_view.dart';

abstract class ServiceListProtocol extends ServiceListViewModelProtocol {
  void Function((String, String) dateOfService)? onTapServiceListAll;
  void Function(Servico service)? onTapResumeService;
  void Function(String error)? onFailureGetMonthlyServices;
  void Function(Tipo serviceType)? onTapServiceType;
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
        showDefaultDialog(
          content: error,
          headTitle: l10n.alertTryAgainLaterTitle,
        );
      }
    };

    widget.viewModel.onTapResumeService = (Servico service) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) {
            return ServicoReview(servico: service, enableEdit: true);
          },
        ),
      );
    };

    widget.viewModel.onTapServiceListAll = ((String, String) dateOfService) {
      final (firstDate, lastDate) = dateOfService;

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ServicosList(
            filterParams: {
              'dateEnd': lastDate,
              'dateStart': firstDate,
            },
          ),
        ),
      );
    };

    widget.viewModel.onTapServiceType = (Tipo type) {
      Navigator.pushNamed(context, ServiceFactory.serviceTypeRoute, arguments: type);
    };
  }
}
