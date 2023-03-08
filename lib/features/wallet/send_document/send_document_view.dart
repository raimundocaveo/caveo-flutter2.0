import 'package:flutter/material.dart';

import '../../../shared/utils/gradients.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/utils/localize.dart';

abstract class SendDocumentViewModelProtocol with ChangeNotifier {
  bool get isLoading;

  void didTapAddDocument();
}

class SendDocumentView extends StatelessWidget {
  final SendDocumentViewModelProtocol viewModel;

  const SendDocumentView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Adicionar documento'),
        flexibleSpace: Container(
          decoration: CaveoGradients.baseGradient(context),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: ApplicationColors.baseBlue01,
        onPressed: viewModel.didTapAddDocument,
        child: const Icon(Icons.add),
      ),
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          if (viewModel.isLoading) {
            return const LoadingPlaceholder();
          }

          return CustomScrollView(
            slivers: [
              SliverList(
                delegate: SliverChildListDelegate([]),
              ),
            ],
          );
        },
      ),
    );
  }
}
