import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher_string.dart';

import 'force_update_view.dart';

abstract class ForceUpdateProtocol extends ForceUpdateViewModelProtocol {
  void Function(String url)? onTapUpdate;
}

class ForceUpdateViewController extends StatefulWidget {
  final ForceUpdateProtocol viewModel;

  const ForceUpdateViewController({super.key, required this.viewModel});

  @override
  State<ForceUpdateViewController> createState() => _ForceUpdateViewControllerState();
}

class _ForceUpdateViewControllerState extends State<ForceUpdateViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return ForceUpdateView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapUpdate = (String url) {
      launchUrlString(url);
    };
  }
}
