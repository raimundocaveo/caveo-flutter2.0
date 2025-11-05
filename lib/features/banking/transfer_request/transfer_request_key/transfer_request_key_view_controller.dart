import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../../support/utils/constants.dart';
import 'transfer_request_key_view.dart';

abstract class TransferRequestKeyProtocol extends TransferRequestKeyViewModelProtocol {
  void Function(num total, String pixKey, String documentNumber)? didTapNext;
  void Function(String description)? showErrorMessage;
  void Function({ required num total, required String pixKey, required String documentNumber })? onRegisterNewPixKey;
  void Function({ required num total, required String pixKey, required String documentNumber })? onNavigateToRegisterNewPixKey;
}

class TransferRequestKeyViewController<ViewModel extends TransferRequestKeyProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const TransferRequestKeyViewController({super.key, required this.viewModel});

  @override
  State<TransferRequestKeyViewController> createState() => _TransferRequestKeyViewControllerState();
}

class _TransferRequestKeyViewControllerState extends State<TransferRequestKeyViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return TransferRequestKeyView(viewModel: widget.viewModel);
  }

  Future<void> _bind() async {
    widget.viewModel.didTapNext = (num total, String pixKey, String documentNumber) async {
      await context.pushNamed(
        'transferRequestConfirmation',
        extra: {
          'amount': total,
          'pixKey': pixKey,
          'documentNumber': documentNumber,
        },
      );
    };

    widget.viewModel.showErrorMessage = (String description) {
      showDefaultBottomSheet(
        context: context,
        title: 'Erro ao validar chave PIX',
        iconPath: Constants.icRedClosePath,
        message: description,
        cancelButtonLabel: 'Fechar',
        onTapCancelButton: context.pop,
        height: 350
      );
    };

    widget.viewModel.onRegisterNewPixKey = ({ required num total, required String pixKey, required String documentNumber }) async {
      showDefaultBottomSheet(
        context: context,
        title: 'Chave PIX destino não cadastrada',
        iconPath: Constants.icRedClosePath,
        message: 'Para realizar uma transferência, é necessário cadastrar a chave PIX destino como uma conta autorizada.',
        cancelButtonLabel: 'Cancelar',
        onTapCancelButton: context.pop,
        confirmButtonLabel: 'Cadastrar',
        onTapConfirmButton: () async {
          await context.pushNamed(
            'pixKeyRegistration',
            extra: {
              'pixKey': pixKey,
              'documentNumber': documentNumber,
              'total': total
            },
          );
          
          if(!mounted) {
            return;
          }

          context.pop();
        },
        height: 450
      );
    };

    widget.viewModel.onNavigateToRegisterNewPixKey = ({ required num total, required String pixKey, required String documentNumber }) async {
      await context.pushNamed(
        'pixKeyRegistration',
        extra: {
          'pixKey': pixKey,
          'documentNumber': documentNumber,
          'total': total
        },
      );
    };

    await widget.viewModel.loadContent();
  }
}
