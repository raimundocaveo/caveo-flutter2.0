import 'package:flutter/cupertino.dart';

import '../../../support/extensions/dialog_extension.dart';
import '../di/service_factory.dart';
import 'service_review_view.dart';

abstract class ServiceReviewProtocol extends ServiceReviewViewModelProtocol {
  void Function()? onCreationSucces;
  void Function(String error)? onFailure;
}

class ServiceReviewViewController extends StatefulWidget {
  final ServiceReviewProtocol viewModel;
  const ServiceReviewViewController({super.key, required this.viewModel});

  @override
  State<StatefulWidget> createState() => _ServiceReviewViewController();
}

class _ServiceReviewViewController extends State<ServiceReviewViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return ServiceReviewView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onCreationSucces = () {
      Navigator.of(context).popUntil(ModalRoute.withName(ServiceFactory.serviceListRoute));
    };

    widget.viewModel.onFailure = (error) {
      if (mounted) {
        showDefaultDialog(
          content: error,
          headTitle: widget.viewModel.l10n.alertTryAgainLaterTitle,
        );
      }
    };
  }
}
