import 'package:flutter/material.dart';

import 'register_person_view.dart';

abstract class RegisterPersonProtocol extends RegisterPersonViewModelProtocol {
  void Function()? onTapBackButton;
}

class RegisterPersonViewController extends StatefulWidget {
  final RegisterPersonProtocol viewModel;

  const RegisterPersonViewController({super.key, required this.viewModel});

  @override
  State<RegisterPersonViewController> createState() => _RegisterPersonViewControllerState();
}

class _RegisterPersonViewControllerState extends State<RegisterPersonViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return RegisterPersonView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapBackButton = () {
      Navigator.pop(context);
    };
  }
}
