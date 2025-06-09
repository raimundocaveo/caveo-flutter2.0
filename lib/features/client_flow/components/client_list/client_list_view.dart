import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';
import '../../../../models/client.dart';
import '../../../../shared/components/cliente_button.dart';
import '../../../../support/placeholders/empty_placeholder.dart';
import '../../../../support/utils/localize.dart';

abstract class ClientListViewModelProtocol {
  int get length;
  bool get isEmptyList;
  Client client(int index);
  String clientName(int index);
  String formattedDocument(int index);
}

class ClientListView<ViewModel extends ClientListViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;
  final Function(Client client) onClientSelected;

  const ClientListView({super.key, required this.onClientSelected, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    if (viewModel.isEmptyList) {
      return SliverToBoxAdapter(
        child: EmptyPlaceholder(message: l10n.looksLikeYouHaventRegisteredAnyClientYetMessage),
      );
    }

    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (_, index) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: Tokens.spacing.s12),
            child: ClienteButton(
              nome: viewModel.clientName(index),
              descricao: viewModel.formattedDocument(index),
              onPressed: () => onClientSelected(viewModel.client(index)),
            ),
          );
        },
        childCount: viewModel.length,
      ),
    );
  }
}
