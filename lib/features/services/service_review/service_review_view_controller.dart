import 'package:flutter/cupertino.dart';

import 'service_review_view.dart';

abstract class ServiceReviewProtocol extends ServiceReviewViewModelProtocol {}

class ServiceReviewViewController extends StatefulWidget {
  final ServiceReviewProtocol viewModel;
  const ServiceReviewViewController({super.key, required this.viewModel});

  @override
  State<StatefulWidget> createState() => _ServiceReviewViewController();
}

class _ServiceReviewViewController extends State<ServiceReviewViewController> {
  @override
  Widget build(BuildContext context) {
    return ServiceReviewView(viewModel: widget.viewModel);
  }
}
