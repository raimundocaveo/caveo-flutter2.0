import 'package:flutter/material.dart';

import 'extract_view.dart';

abstract class ExtractProtocol extends ExtractViewModelProtocol {
  void getBankExtract();
}

class ExtractViewController extends StatefulWidget {
  final ExtractProtocol viewModel;

  const ExtractViewController({super.key, required this.viewModel});

  @override
  State<ExtractViewController> createState() => _ExtractViewControllerState();
}

class _ExtractViewControllerState extends State<ExtractViewController> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.getBankExtract();
  }

  @override
  Widget build(BuildContext context) {
    return ExtractView(viewModel: widget.viewModel);
  }
}
