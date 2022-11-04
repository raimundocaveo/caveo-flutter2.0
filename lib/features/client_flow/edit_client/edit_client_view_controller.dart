import 'package:flutter/material.dart';

import '../../../shared/components/toast.dart';
import 'edit_client_view.dart';

abstract class EditClientProtocol extends EditClientViewModelProtocol {
  void Function()? onSucessUpdate;
}

class EditClientViewController<ViewModel extends EditClientProtocol> extends StatefulWidget {
  final ViewModel viewModel;
  static const String route = 'edit_client';

  const EditClientViewController({super.key, required this.viewModel});

  @override
  State<EditClientViewController> createState() => _EditClientViewControllerState();
}

class _EditClientViewControllerState extends State<EditClientViewController> {
  @override
  void initState() {
    _bind();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return EditClientView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onSucessUpdate = () {
      Navigator.pop<bool>(context, true);

      ScaffoldMessenger.of(context).showSnackBar(
        ToastAlerts.successMessage(message: 'Cliente atualizado'),
      );
    };
  }
}
