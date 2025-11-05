import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/services.dart';

import '../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../support/utils/constants.dart';
import '../../support/utils/localize.dart';
import 'bank_data_view.dart';

abstract class BankDataProtocol extends BankDataViewModelProtocol {
  @override
  Future<void> loadContent();
  Function(String error)? onFailureGetBankData;
  Function(String text)? onCopyToClipboard;
}

class BankDataViewController extends StatefulWidget {
  final BankDataProtocol viewModel;

  const BankDataViewController({super.key, required this.viewModel});

  @override
  State<BankDataViewController> createState() => _BankDataViewControllerState();
}

class _BankDataViewControllerState extends State<BankDataViewController> {
  final l10n = Localize.instance.l10n;

  @override
  void initState() {
    super.initState();
    _bind();
    widget.viewModel.loadContent();
  }

  @override
  Widget build(BuildContext context) {
    return BankDataView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onFailureGetBankData = (error) {
      showDefaultBottomSheet(
        context: context,
        title: 'Erro ao carregar dados bancários',
        iconPath: Constants.icRedClosePath,
        message: error,
        cancelButtonLabel: 'Fechar',
        onTapCancelButton: context.pop,
        height: 350
      );
    };

    widget.viewModel.onCopyToClipboard = (text) {
      Clipboard.setData(ClipboardData(text: text));
      showDefaultBottomSheet(
        context: context,
        title: 'Dados copiados',
        iconPath: Constants.icCheckPagePath,
        message: 'Os dados foram copiados para a área de transferência',
        cancelButtonLabel: 'Fechar',
        onTapCancelButton: context.pop,
        height: 350
      );
    };
  }
}
