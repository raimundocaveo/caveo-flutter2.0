import 'package:flutter/material.dart';

import '../../../../shared/components/cliente_button.dart';
import '../../../../shared/models/cliente_model.dart';
import '../../../../support/placeholders/empty_placeholder.dart';
import '../../../../support/utils/localize.dart';

abstract class ClientListViewModelProtocol {
  int get length;
  bool get isEmptyList;
  Cliente client(int index);
  String nameClient(int index);
  String formattedDocument(int index);
}

class ClientListView<ViewModel extends ClientListViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;
  final Function(Cliente) onClientSelected;

  const ClientListView({super.key, required this.onClientSelected, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    if (viewModel.isEmptyList) {
      return EmptyPlaceholder(message: l10n.looksLikeYouHaventRegisteredAnyClientYetMessage);
    }

    return ListView.separated(
      shrinkWrap: true,
      padding: const EdgeInsets.only(top: 12),
      physics: const NeverScrollableScrollPhysics(),
      separatorBuilder: (_, __) => const SizedBox(height: 20),
      itemCount: viewModel.length,
      itemBuilder: (_, int index) {
        return ClienteButton(
          nome: viewModel.nameClient(index),
          descricao: viewModel.formattedDocument(index),
          onPressed: () => onClientSelected(viewModel.client(index)),
        );
      },
    );
  }
}
