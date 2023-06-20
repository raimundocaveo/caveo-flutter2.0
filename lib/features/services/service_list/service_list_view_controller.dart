import 'package:flutter/material.dart';

import '../../../shared/models/servico_model.dart';
import '../../../shared/screens/forms/servico/servico_review.dart';
import '../../../shared/screens/servicos/servicos_list.dart';
import 'service_lis_view.dart';

abstract class ServiceListProtocol extends ServiceListViewModelProtocol {
  void Function(Map<String, dynamic>)? onTapServiceItem;
  void Function(Servico service)? onTapResumeService;
  void Function()? onTapServiceListAll;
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
    widget.viewModel.getServices();
    widget.viewModel.getRecentServices();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return ServiceListView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapResumeService = (Servico service) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) {
            return ServicoReview(
              servico: service,
              enableEdit: true,
            );
          },
        ),
      );
    };

    widget.viewModel.onTapServiceListAll = () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ServicosList(
            filterParams: const {
              'dateEnd': '',
              'dateStart': '',
            },
          ),
        ),
      );
    };
  }
}
