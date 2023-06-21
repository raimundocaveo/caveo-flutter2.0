import 'package:flutter/material.dart';

import '../../support/components/custom_snack_bar.dart';
import '../../support/extensions/dialog_extension.dart';
import '../../support/extensions/snack_bar_extension.dart';
import 'bank_data_view.dart';

abstract class BankDataProtocol extends BankDataViewModelProtocol {
  void Function(String error)? onFailureSaveBankData;
  void Function()? onSaveBankData;

  void loadContent();
}

class BankDataViewController extends StatefulWidget {
  final BankDataProtocol viewModel;
  const BankDataViewController({super.key, required this.viewModel});

  @override
  State<BankDataViewController> createState() => _BankDataViewControllerState();
}

class _BankDataViewControllerState extends State<BankDataViewController> {
  @override
  void initState() {
    _bind();
    widget.viewModel.loadContent();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BankDataView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onSaveBankData = () {
      showSnackBar(const CustomSnackBar(text: 'Dados salvos com sucesso'));
    };

    widget.viewModel.onFailureSaveBankData = (error) {
      showDefaultDialog(
        content: error,
        headTitle: 'Deu xabu',
      );
    };
  }
}
