import 'package:flutter/material.dart';

import '../../../shared/components/cliente_button.dart';
import '../../../shared/models/cliente_model.dart';
import '../../../shared/utils/cnpj.dart';
import '../../../shared/utils/cpf.dart';
import '../../../support/placeholders/empty_placeholder.dart';
import '../../../support/utils/localize.dart';

class ListViewClient extends StatelessWidget {
  final List<Cliente> clientList;
  final Function(Cliente) onClientSelected;

  const ListViewClient({super.key, required this.clientList, required this.onClientSelected});

//TODO use viewModel
  String _formatDocument(String document) {
    if (document.length == 11) return CPF.format(document)!;
    return CNPJ.format(document)!;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    if (clientList.isEmpty) {
      return EmptyPlaceholder(message: l10n.looksLikeYouHaventRegisteredAnyClientYetMessage);
    }

    return Padding(
      padding: const EdgeInsets.only(top: 12.0),
      child: ListView.separated(
        separatorBuilder: (_, __) => const Divider(),
        itemCount: clientList.length,
        itemBuilder: (_, int index) {
          return ClienteButton(
            nome: clientList[index].name!,
            descricao: _formatDocument(clientList[index].documentNumber!),
            onPressed: () => onClientSelected(clientList[index]),
          );
        },
      ),
    );
  }
}
