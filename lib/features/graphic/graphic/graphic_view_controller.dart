import 'package:flutter/material.dart';

import '../../../support/placeholders/loading_placeholder.dart';
import 'graphic_view.dart';

abstract class GraphicProtocol extends GraphicViewModeProtocol {
  void getInvoicing();
  void Function() onGetStartGraphicMonth;
  void Function() onSuccessGraphicMonth;
  void Function(String error) onFailureGraphicMonth;
}

class GraphicViewController extends StatefulWidget {
  final GraphicProtocol viewModel;

  const GraphicViewController({Key key, @required this.viewModel}) : super(key: key);

  @override
  State<GraphicViewController> createState() => _GraphicViewControllerState();
}

class _GraphicViewControllerState extends State<GraphicViewController> {
  bool _isLoading = true;

  @override
  void initState() {
    widget.viewModel.getInvoicing();
    _bind();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Expanded(
        flex: 7,
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: const LoadingPlaceholder(),
        ),
      );
    }

    return GraphicView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onGetStartGraphicMonth = () {
      if (mounted) setState(() => _isLoading = false);
    };

    widget.viewModel.onSuccessGraphicMonth = () {
      if (mounted) setState(() => _isLoading = false);
    };

    widget.viewModel.onFailureGraphicMonth = (error) {};
  }
}
