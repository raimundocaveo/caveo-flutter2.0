import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class UpdateDialog extends StatelessWidget {
  final void Function() action;

  const UpdateDialog({Key key, @required this.action}) : super(key: key);

  Widget get _materialDialogWidget {
    return AlertDialog(
      title: const Text('Nova Atualização'),
      content: const Text('Existe uma nova versão disponível na loja, por favor atualize.'),
      actions: [
        TextButton(
          onPressed: action,
          child: const Text('Atualizar'),
        ),
      ],
    );
  }

  Widget get _cupertinoDialogWidget {
    return CupertinoAlertDialog(
      title: const Text('Nova Atualização'),
      content: const Text('Existe uma nova versão disponível na loja, por favor atualize.'),
      actions: [
        TextButton(
          onPressed: action,
          child: const Text('Atualizar'),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    if (Platform.isAndroid) return _materialDialogWidget;

    return _cupertinoDialogWidget;
  }
}
